$key = "sk-local-free-2026"
$body = @{
  model = "deepseek-deepseek-v4.1-flash-free"
  messages = @(@{ role = "user"; content = "Say hello in one short sentence." })
} | ConvertTo-Json -Depth 5

$r = Invoke-RestMethod -Uri "http://127.0.0.1:8787/v1/chat/completions" `
  -Method Post `
  -Headers @{ Authorization = "Bearer $key" } `
  -ContentType "application/json" `
  -Body $body

Write-Host "MODEL: $($r.model)" -ForegroundColor Green
Write-Host "REPLY: $($r.choices[0].message.content)"
