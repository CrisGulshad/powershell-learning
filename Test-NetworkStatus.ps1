$connection = Test-Connection -ComputerName google.com -Count 2 -Quiet

if ($connection) {
    Write-Host "Connection successful"
} else {
    Write-Host "Connection failed"
}$connection = Test-Connection -ComputerName google.com -Count 2 -Quiet

if ($connection) {
    Write-Host "Connection successful"
} else {
    Write-Host "Connection failed"
}
