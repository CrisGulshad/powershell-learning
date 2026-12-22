$services = Get-Service | Where-Object {$_.Status -eq "Running"}

$services | Select-Object Name, DisplayName, Status |
    Export-Csv -Path "$env:USERPROFILE\RunningServices.csv" -NoTypeInformation

Write-Host "Report created successfully" -ForegroundColor Green
