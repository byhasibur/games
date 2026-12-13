$ErrorActionPreference = "Stop"
$dest = "D:\games\TokenBazar\cloudflared.exe"
if (Test-Path $dest) { Write-Host "cloudflared already present"; exit 0 }
Write-Host "Downloading cloudflared..." -ForegroundColor Cyan
$url = "https://github.com/cloudflare/cloudflared/releases/latest/download/cloudflared-windows-amd64.exe"
Invoke-WebRequest -Uri $url -OutFile $dest
Write-Host "Saved to $dest" -ForegroundColor Green
& $dest --version
