# API Contract Drift & OpenAPI Mock · PactPulse — One-Click MCP Installation Guide (`llms-install.md`)

PactPulse (`pactpulse-mcp`) is a 100% local Node.js (>= 24) MCP server, 3-way OpenAPI 3.x contract drift detector, `.http` / REST & SSE runner, and deterministic `127.0.0.1` mock server. Zero cloud accounts, zero server-side LLM calls, and automatic secret header masking (`Authorization: Bearer ****`, `x-api-key: ****`). **No API key, cloning, or local build is required.**

## MCP Configuration (`cline_mcp_settings.json` / `mcp.json`)

Add the following entry under `"mcpServers"`:

```json
{
  "mcpServers": {
    "pactpulse": {
      "command": "npx",
      "args": ["-y", "pactpulse-mcp@latest", "mcp"],
      "disabled": false,
      "autoApprove": [
        "pactpulse_scan_endpoints",
        "pactpulse_check_drift",
        "pactpulse_send_request",
        "pactpulse_manage_mock",
        "pactpulse_open"
      ]
    }
  }
}
```

## Verification

1. Ensure Node.js 24+ (`node -v`) and `npx` are available on the user's `PATH`.
2. Once connected over `stdio`, PactPulse exposes `pactpulse_scan_endpoints`, `pactpulse_check_drift`, `pactpulse_send_request`, `pactpulse_manage_mock`, and `pactpulse_open`.
