# Disable-Device.ps1
# 관리자 권한 필요

# MSPower_DeviceEnable WMI 클래스에서 Enable 속성을 false로 설정
Get-WmiObject MSPower_DeviceEnable -Namespace root\wmi | ForEach-Object {
    $_.enable = $false
    $_.psbase.put()
}

Write-Host "All devices handled by MSPower_DeviceEnable have been disabled." -ForegroundColor Yellow
