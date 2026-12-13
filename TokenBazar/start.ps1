$ErrorActionPreference = "Stop"
Set-Location "D:\games\TokenBazar"
$env:PYTHONUTF8 = "1"
$env:PYTHONIOENCODING = "utf-8"
& ".\.venv\Scripts\Activate.ps1"
Write-Host "Starting TokenBazar gateway on http://0.0.0.0:8787 ..." -ForegroundColor Cyan
litellm --config config.yaml --host 0.0.0.0 --port 8787
