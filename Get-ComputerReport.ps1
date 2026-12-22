$os = Get-CimInstance Win32_OperatingSystem
$pc = Get-CimInstance Win32_ComputerSystem

Write-Host "Computer name: $env:COMPUTERNAME"
Write-Host "Manufacturer: $($pc.Manufacturer)"
Write-Host "Model: $($pc.Model)"
Write-Host "Operating system: $($os.Caption)"
Write-Host "RAM: $([math]::Round($pc.TotalPhysicalMemory / 1GB, 2)) GB"
Write-Host "Last restart: $($os.LastBootUpTime)"
