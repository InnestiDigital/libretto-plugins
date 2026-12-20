# Examples

Runnable configuration files, starter prompts, multi-agent coordination guides, and deterministic evaluation specs for Libretto CMS MCP.

## Directory

- [`clients/`](clients/) — Verified configs for Cursor (`.cursor/mcp.json` + `.cursor/rules/libretto.mdc`), VS Code (`.vscode/mcp.json` + `.vscode/libretto.code-snippets`), Codex (`config.toml`), Gemini CLI (`settings.json`), Antigravity (`mcp_config.json`), and raw Streamable HTTP (`curl/quickstart.sh`).
- [`prompts/`](prompts/) — Eight ready-to-copy starter prompts covering orientation, copy updates, W3C DTCG tokens, EN→IT localization, accessibility audits, CMYK PDF/X-4 print canvases, reference pixel diffs, and pre-publish client handover checks.
- [`workflows/multi-agent-concurrent-editing.md`](workflows/multi-agent-concurrent-editing.md) — Running Designer, Translator, and QA agents in parallel without clobbering edits via scoped `baseRevisions`.
- [`evals/`](evals/) — Ten deterministic evaluation cases asserting safe tool chains, human-gated publish/delete refusal, PII lock handling, and concurrency recovery.

All JSON, `.code-snippets`, and TOML files under `examples/` are syntax-checked automatically in CI.
