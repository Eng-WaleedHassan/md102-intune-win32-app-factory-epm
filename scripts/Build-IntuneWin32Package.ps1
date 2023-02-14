<#
.SYNOPSIS
    Automates .intunewin package generation and SHA256 hash manifest creation for Intune EPM & Win32 upload.
#>
param(
    [Parameter(Mandatory)][string]$SourceFolder,
    [Parameter(Mandatory)][string]$SetupFile,
    [Parameter(Mandatory)][string]$OutputFolder,
    [string]$ToolPath = "C:\Tools\IntuneWinAppUtil.exe"
)
if (-not (Test-Path $OutputFolder)) { New-Item -ItemType Directory -Path $OutputFolder -Force | Out-Null }
& $ToolPath -c $SourceFolder -s $SetupFile -o $OutputFolder -q
$hash = Get-FileHash -Path (Join-Path $SourceFolder $SetupFile) -Algorithm SHA256
[PSCustomObject]@{ File=$SetupFile; SHA256=$hash.Hash; BuiltAt=(Get-Date -Format "o") } | ConvertTo-Json | Set-Content (Join-Path $OutputFolder "epm-hash-manifest.json")
Write-Host "Built .intunewin and EPM SHA256 manifest in $OutputFolder" -ForegroundColor Green
