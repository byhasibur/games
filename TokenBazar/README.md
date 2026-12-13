# TokenBazar

One key, many AI models — local payment, Bangla support.

Location: `D:\games\TokenBazar`

## Start
```
cd D:\games\TokenBazar
.\start.ps1
```
Gateway: http://127.0.0.1:8787

## Test
```
.\test.ps1
```

## How customers use it
1. Base URL: `http://127.0.0.1:8787/v1` (or the public link)
2. API key: `sk-local-free-2026`
3. Model: `deepseek-deepseek-v4.1-flash-free`

OpenAI-compatible, so it works in OpenCode / Cline / any tool.

## Public link
```
.\get-tunnel.ps1
.\cloudflared.exe tunnel --url http://127.0.0.1:8787
```
Give customers the `https://....trycloudflare.com` link.

## Free models
46 free models are in `config.yaml`.

## Note
The master key is shared, so per-customer usage is not tracked.
Later: per-user keys + limits (New API, or LiteLLM + Postgres).
