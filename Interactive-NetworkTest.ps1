$website = Read-Host "Enter a website"

$connection = Test-Connection -ComputerName $website -Count 2 -Quiet

if ($connection) {
    Write-Host "Connection successful"
} else {
    Write-Host "Connection failed"
}
