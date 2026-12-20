#!/usr/bin/env bash
set -euo pipefail

# Streamable HTTP quickstart for Libretto CMS MCP.
# Both Content-Type and Accept headers are required (omitting text/event-stream returns HTTP 406).

BASE_URL="${LIBRETTO_URL:-https://librettocms.com}"
MCP_URL="${BASE_URL%/}/api/mcp"

if [[ -z "${LIBRETTO_MCP_TOKEN:-}" ]]; then
  echo "Error: export LIBRETTO_MCP_TOKEN from Libretto (Account › Agents) before running this script." >&2
  exit 1
fi

post_mcp() {
  local payload="$1"
  curl -sS -X POST "$MCP_URL" \
    -H "Authorization: Bearer $LIBRETTO_MCP_TOKEN" \
    -H "Content-Type: application/json" \
    -H "Accept: application/json, text/event-stream" \
    -d "$payload"
  printf '\n'
}

echo "==> 1. initialize"
post_mcp '{"jsonrpc":"2.0","id":1,"method":"initialize","params":{"protocolVersion":"2025-06-18","capabilities":{},"clientInfo":{"name":"curl-quickstart","version":"1.0.0"}}}'

echo "==> 2. site_context"
post_mcp '{"jsonrpc":"2.0","id":2,"method":"tools/call","params":{"name":"site_context","arguments":{}}}'

echo "==> 3. discover_operations (compact index)"
post_mcp '{"jsonrpc":"2.0","id":3,"method":"tools/call","params":{"name":"discover_operations","arguments":{}}}'
