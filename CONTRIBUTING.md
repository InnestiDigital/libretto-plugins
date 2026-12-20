# Contributing to libretto-plugins

Thanks for helping improve Libretto's MCP plugin, `libretto-files` server, skills, client examples, and evals.

## Repository Layout

- `server.json` — Official MCP Registry manifest (`io.github.InnestiDigital/libretto`)
- `package.json` — Zero-dependency `@librettocms/files-mcp` npm package manifest
- `plugins/libretto/.mcp.json` — Remote OAuth 2.1 `libretto` server and local `libretto-files` stdio server
- `plugins/libretto/server/libretto-files.mjs` — Zero-dependency local uploader (`Node.js >= 18`)
- `plugins/libretto/skills/` — Seven Claude Code skills
- `plugins/libretto/reference/recipes/` — Hand-written multi-step editing recipes
- `plugins/libretto/reference/operations/` — **Generated** from `data/agent-registry.json` (do not edit by hand)
- `examples/` — Runnable client configs, starter prompts, multi-agent workflow, and deterministic eval specs

## Local Verification

Run every check before opening a pull request:

```bash
node scripts/reference-from-registry.mjs --check
node scripts/check-names.mjs
node scripts/test-libretto-files.mjs
node plugins/libretto/server/libretto-files.mjs --version
node plugins/libretto/server/libretto-files.mjs --help
```

If you edit any `.json`, `.code-snippets`, or `.toml` file under `examples/` or root, validate its syntax with Python's `json` / `tomllib` modules or wait for CI.

## Naming and Security Rules

- `scripts/check-names.mjs` fails on any op, door, resource, tool, place, or relative link absent from `data/agent-registry.json` or this repo.
- Never commit API tokens, personal machine paths, or private tenant data.
- Keep `plugins/libretto/server/libretto-files.mjs` zero-dependency and compatible with Node.js 18+.
- Keep version numbers aligned across `package.json`, `server.json`, `plugins/libretto/.claude-plugin/plugin.json`, and `SERVER.version` in `plugins/libretto/server/libretto-files.mjs`.

## Syncing the Registry

Maintainers regenerate the operation reference strictly from a Libretto CMS registry dump:

```bash
node scripts/reference-from-registry.mjs --sync /path/to/agent-registry.json
```

## Feedback Loop

- Public DX, client configs, examples, and plugin enhancements: open an issue or pull request here.
- Private tenant issues or unexpected MCP refusals on your workspace: call the `report_issue` MCP tool so the ticket stays private inside **Account › Reports**.
