# Windows 바탕화면에 웹 프로그램 바로가기를 만듭니다.
$ErrorActionPreference = "Stop"
$config = Get-Content (Join-Path $PSScriptRoot "config.js") -Raw
if ($config -match 'appUrl:\s*"([^"]+)"') { $appUrl = $Matches[1] }
if (-not $appUrl -or $appUrl -like "*YOUR-DOMAIN*") {
  Write-Host "config.js의 appUrl을 실제 프로그램 주소로 먼저 변경하세요." -ForegroundColor Yellow
  Read-Host "Enter를 누르면 종료합니다"
  exit 1
}
$desktop = [Environment]::GetFolderPath("Desktop")
$shortcutPath = Join-Path $desktop "렌즈 마크 검색 및 가격 비교.url"
@("[InternetShortcut]", "URL=$appUrl") | Set-Content -Path $shortcutPath -Encoding ASCII
Write-Host "바탕화면 바로가기를 만들었습니다: $shortcutPath" -ForegroundColor Green
Read-Host "Enter를 누르면 종료합니다"
