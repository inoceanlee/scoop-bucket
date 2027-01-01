param(
    [String]$Upstream = 'inoceanlee/scoop-bucket:main'
)

. "$PSScriptRoot/Invoke-ScoopBucketCommand.ps1"
Invoke-ScoopBucketCommand -Name 'auto-pr' -Parameters @{ Upstream = $Upstream } @args
