# Script to check for GPOs or Logon Scripts that create Mapped Network Drives
# Export all GPOs to XML
$GPOXml = Get-GPOReport -All -ReportType Xml

# Search for Drive Maps settings
Write-Host "`n=== Checking for Drive Maps in GPOs ==="
$DriveMaps = $GPOXml | Select-String -Pattern "Drive Maps"
if ($DriveMaps) {
    $DriveMaps | ForEach-Object { $_.Line }
} else {
    Write-Host "No Drive Maps settings found in any GPO."
}

# Search for Logon Scripts
Write-Host "`n=== Checking for Logon Scripts in GPOs ==="
$LogonScripts = $GPOXml | Select-String -Pattern "<Scripts>"
if ($LogonScripts) {
    $LogonScripts | ForEach-Object { $_.Line }
} else {
    Write-Host "No Logon Scripts found in any GPO."
}
