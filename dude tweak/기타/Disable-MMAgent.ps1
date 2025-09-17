# Disable-MMAgent.ps1
# 관리자 권한에서 실행 필요

# 현재 MMAgent 상태 확인
Get-MMAgent

# 메모리 압축(memory compression) 비활성화
Disable-MMAgent -mc

Write-Host "Memory Compression has been disabled. Please restart your PC for changes to take effect." -ForegroundColor Green
