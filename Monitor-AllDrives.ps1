$drives = Get-PSDrive -PSProvider FileSystem

foreach ($drive in $drives) {
    $freeGB = [math]::Round($drive.Free / 1GB, 2)

    Write-Host "Drive $($drive.Name): $freeGB GB available"

    if ($freeGB -lt 20) {
        Write-Host "Warning: Low disk space" -ForegroundColor Red
    } else {
        Write-Host "Disk space is healthy" -ForegroundColor Green
    }
}
