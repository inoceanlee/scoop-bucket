$ErrorActionPreference = 'Stop'

function Clear-ScoopDownloadPartial {
    param([Parameter(Mandatory = $true)] [string]$Path)
    if (Test-Path -LiteralPath $Path) {
        Remove-Item -LiteralPath $Path -Force
    }
}

function Get-ScoopAria2Arguments {
    param(
        [Parameter(Mandatory = $true)] [string]$Url,
        [Parameter(Mandatory = $true)] [string]$Destination
    )
    $arguments = @(
        '--allow-overwrite=true'
        '--auto-file-renaming=false'
        '--continue=true'
        '--no-conf=true'
        '--min-tls-version=TLSv1.2'
        "--retry-wait=$(get_config 'aria2-retry-wait' 2)"
        "--split=$(get_config 'aria2-split' 5)"
        "--max-connection-per-server=$(get_config 'aria2-max-connection-per-server' 5)"
        "--min-split-size=$(get_config 'aria2-min-split-size' '5M')"
        '--summary-interval=0'
        "--dir=$(Split-Path -Parent $Destination)"
        "--out=$(Split-Path -Leaf $Destination)"
    )
    if ((get_config PROXY) -ne 'none') {
        $proxy = [Net.WebRequest]::DefaultWebProxy
        if ($proxy -and $proxy.Address) {
            $arguments += "--all-proxy=$($proxy.Address.Authority)"
        }
        if ($proxy -and $proxy.Credentials -and $proxy.Credentials.UserName) {
            $arguments += "--all-proxy-user=$($proxy.Credentials.UserName)"
        }
        if ($proxy -and $proxy.Credentials -and $proxy.Credentials.Password) {
            $arguments += "--all-proxy-passwd=$($proxy.Credentials.Password)"
        }
    }
    $extraOptions = get_config 'aria2-options'
    if ($extraOptions) {
        $arguments += $extraOptions
    }
    $arguments += $Url
    return $arguments
}

function Save-ScoopFile {
    param(
        [Parameter(Mandatory = $true)] [string]$Url,
        [Parameter(Mandatory = $true)] [string]$Destination
    )
    $errors = New-Object System.Collections.Generic.List[string]
    $aria2 = $null
    if (get_config 'aria2-enabled' $true) {
        $aria2 = Get-HelperPath -Helper Aria2
    }
    if ($aria2) {
        $aria2Arguments = Get-ScoopAria2Arguments -Url $Url -Destination $Destination
        & $aria2 @aria2Arguments
        if (($LASTEXITCODE -eq 0) -and (Test-Path -LiteralPath $Destination) -and ((Get-Item -LiteralPath $Destination).Length -gt 0)) {
            return
        }
        $errors.Add("aria2c failed with exit code $LASTEXITCODE")
        Clear-ScoopDownloadPartial -Path $Destination
        Clear-ScoopDownloadPartial -Path "$Destination.aria2"
    }
    $curl = Get-Command curl.exe -CommandType Application -ErrorAction SilentlyContinue
    if ($curl) {
        & $curl.Source '--fail' '--location' '--connect-timeout' '15' '--retry' '3' '--retry-delay' '2' '--output' $Destination $Url
        if (($LASTEXITCODE -eq 0) -and (Test-Path -LiteralPath $Destination) -and ((Get-Item -LiteralPath $Destination).Length -gt 0)) {
            return
        }
        $errors.Add("curl.exe failed with exit code $LASTEXITCODE")
        Clear-ScoopDownloadPartial -Path $Destination
    }
    $downloaded = $false
    try {
        Invoke-WebRequest -Uri $Url -OutFile $Destination -UseBasicParsing
        $downloaded = (Test-Path -LiteralPath $Destination) -and ((Get-Item -LiteralPath $Destination).Length -gt 0)
        if (!$downloaded) {
            $errors.Add('Invoke-WebRequest returned an empty file')
        }
    } catch {
        $errors.Add("Invoke-WebRequest failed: $($_.Exception.Message)")
        Clear-ScoopDownloadPartial -Path $Destination
    }
    if ($downloaded) {
        return
    }
    throw "Failed to download $Url : $($errors -join '; ')"
}
