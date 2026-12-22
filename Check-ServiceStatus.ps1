$serviceName = Read-Host "Enter a service name"
$service = Get-Service -Name $serviceName -ErrorAction SilentlyContinue

if ($null -eq $service) {
    Write-Host "Service not found" -ForegroundColor Red
} elseif ($service.Status -eq "Running") {
    Write-Host "Service is running" -ForegroundColor Green
} else {
    Write-Host "Service is stopped" -ForegroundColor Yellow
}
