Write-Host "---DIAGNOSTICO WINDOWS---"
hostname

$OS = Get-CimInstance Win32_OperatingSystem
$TotalRAM = [math]::Round($OS.TotalVisibleeMemorySize / 1MB,2)
$FreeRAM = [math]::Round($OS.FreePhysicalMemorySize /1MB,2)
Write-Host "RAM: Total: $TotalRAM GB | Libre: $FreeRAM GB"

$Disk = Get-PSDrive C |Select-Object @Name="Used(GB)";Expression={[math]::round(($_.Used/1GB),2)}}, @Name="Free(GB)";Expression={[math]::round(($_.Free/1GB),2)}}
Write-Host "Espacio en Disco (C:):"
$Disk | Format-Table

Get-NetIPAdress -AddressFamily IPv4 | Where InterfaceAlias -like "*Ethernet 2*" | Select IPAddress
Write-Host "--------------------------"