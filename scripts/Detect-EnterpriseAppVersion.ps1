<#
.SYNOPSIS
    Standard Intune Win32 PowerShell detection script validating minimum version across HKLM 64-bit/32-bit hives.
#>
param([string]$DisplayNamePattern = "FortiClient*", [version]$MinVersion = "7.2.4")
$paths = @("HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion\Uninstall\*", "HKLM:\SOFTWARE\WOW6432Node\Microsoft\Windows\CurrentVersion\Uninstall\*")
$app = Get-ItemProperty $paths -ErrorAction SilentlyContinue | Where-Object { $_.DisplayName -like $DisplayNamePattern } | Select-Object -First 1
if ($app -and ([version]$app.DisplayVersion -ge $MinVersion)) {
    Write-Output "Detected $($app.DisplayName) v$($app.DisplayVersion)"
    exit 0
}
exit 1
