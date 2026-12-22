$services = Get-Service

$services | Select-Object Name, DisplayName, Status |
    Export-Csv -Path "$env:USERPROFILE\ServicesReport.csv" -NoTypeInformation

Write-Host "Report created successfully" -ForegroundColor Green
