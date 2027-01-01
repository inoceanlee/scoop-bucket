$ErrorActionPreference = 'Stop'

$ScoopBucketPath = Join-Path $PSScriptRoot '..\bucket'

function Invoke-ScoopBucketCommand {
    [CmdletBinding(PositionalBinding = $false)]
    param(
        [Parameter(Mandatory = $true)]
        [string]$Name,
        [hashtable]$Parameters = @{},
        [Parameter(ValueFromRemainingArguments = $true)]
        [object[]]$RemainingArguments = @()
    )
    if (!$env:SCOOP_HOME) {
        $env:SCOOP_HOME = Convert-Path (scoop prefix scoop)
    }
    $commandPath = Join-Path $env:SCOOP_HOME "bin\$Name.ps1"
    if (!(Test-Path -LiteralPath $commandPath -PathType Leaf)) {
        throw "Scoop command script not found: $commandPath"
    }
    & $commandPath -Dir $ScoopBucketPath @Parameters @RemainingArguments
}
