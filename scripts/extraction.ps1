$ErrorActionPreference = 'Stop'

function Remove-ScoopResidue {
    param([Parameter(Mandatory = $true)] [string]$Path)
    Get-ChildItem -LiteralPath $Path -Force | Where-Object { $_.Name -like '$*' } | Remove-Item -Recurse -Force
}
