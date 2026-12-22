$disk = Get-PSDrive -Name C
$freeGB = [math]::Round($disk.Free / 1GB, 2)

Write-Host "Available disk space: $freeGB GB"

if ($freeGB -lt 20) {
    Write-Host "Warning: Low disk space" -ForegroundColor Red
} else {
    Write-Host "Disk space is healthy" -ForegroundColor Green
}
