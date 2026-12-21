# Libretto — Agent-First CMS MCP Server & Claude Code Plugin

[![Libretto MCP server](https://glama.ai/mcp/servers/InnestiDigital/libretto-plugins/badges/score.svg)](https://glama.ai/mcp/servers/InnestiDigital/libretto-plugins)
[![Libretto MCP connector](https://glama.ai/mcp/connectors/io.github.InnestiDigital/libretto/badges/score.svg)](https://glama.ai/mcp/connectors/io.github.InnestiDigital/libretto)
[![Add to Claude](https://img.shields.io/badge/Add_to-Claude-D97757?style=flat-square&logo=claude&logoColor=white)](https://claude.ai/directory/libretto-cms)
[![CI](https://github.com/InnestiDigital/libretto-plugins/actions/workflows/ci.yml/badge.svg)](https://github.com/InnestiDigital/libretto-plugins/actions/workflows/ci.yml)
[![Add to Cursor](https://cursor.com/deeplink/mcp-install-dark.svg)](https://cursor.com/en/install-mcp?name=libretto&config=eyJ1cmwiOiJodHRwczovL2xpYnJldHRvY21zLmNvbS9hcGkvbWNwIn0=)
[![Install in VS Code](https://img.shields.io/badge/VS_Code-Install_Libretto_MCP-0098FF?style=flat-square&logo=visualstudiocode&logoColor=white)](https://vscode.dev/redirect/mcp/install?name=libretto&config=%7B%22type%22%3A%22http%22%2C%22url%22%3A%22https%3A%2F%2Flibrettocms.com%2Fapi%2Fmcp%22%7D)

[English](#english) · [Italiano](#italiano) · [Create a free studio workspace](https://librettocms.com/register) · [Docs](https://docs.librettocms.com/start/connect-agent) · [Examples](examples/)

---

## English

**Libretto** ([librettocms.com](https://librettocms.com)) is an agent-first, multi-tenant visual CMS for design studios and AI-native web teams—unifying structured web authoring, W3C DTCG design systems, declarative CSS/WAAPI motion, and guardrailed **CMYK PDF/X-4** print canvases in one validated workspace.

Agents connect over **Streamable HTTP MCP** (`https://librettocms.com/api/mcp`) using **OAuth 2.1** browser sign-in or scoped workspace Bearer tokens. Every edit is schema-validated, dry-runnable, visually previewed, and recorded as an atomically undoable step in revision history. Changes land in draft; the public site changes only when a person publishes.

> **Start free forever:** [Create a Studio Sandbox workspace at librettocms.com/register](https://librettocms.com/register) — instant console entry, full 8-tool MCP access, W3C DTCG design tokens, and Print Studio Compose with no credit card required.

### Benchmarks (Context Cost & Verification)

Instead of registering hundreds of bloated tool definitions into every prompt, Libretto exposes **8 composable tools** backed by progressive discovery (`offline-word4-v1` deterministic tokenizer):

| Metric | Naive Approach | Libretto MCP | Reduction |
| :--- | ---: | ---: | ---: |
| Tool definitions + instructions (8 tools vs. 206 raw ops) | 1,404,104 tok | **15,797 tok** (14,893 wire + 904 instructions) | **−98.9%** |
| `discover_operations` progressive index | 36,223 tok | **1,370 tok** | **−96.2%** |
| 7 seeded core sites combined first-contact budget | 285,721 tok | **33,083 tok** (median 4,060 tok/site) | **−88.4%** |

Additional verified engineering baselines:
- **Visual regression:** `0-pixel` tolerance on dual offline `render_preview` captures (`1440 × 900` desktop and `390 × 844` mobile).
- **Print Studio PDF/X-4:** `14` automated ISO 15930-7 structural checks.
- **Motion IP:** `0` GSAP dependencies (pure CSS scroll-driven animations + WAAPI).

### Quick Connect (All MCP Clients)

Endpoint: **`https://librettocms.com/api/mcp`** (Streamable HTTP, OAuth 2.1 with PKCE S256 or Bearer token).

#### 1. Claude Code (OAuth 2.1 — recommended)

For remote editing with zero static tokens:

```bash
claude mcp add --transport http libretto https://librettocms.com/api/mcp
```

Or install the full **Claude Code plugin** (`libretto@libretti`), which connects `libretto` over OAuth 2.1 by default and adds local `libretto-files` uploads plus 7 skills:

```text
/plugin marketplace add InnestiDigital/libretto-plugins
/plugin install libretto@libretti
```

> Choose either `claude mcp add ... libretto` or the plugin `libretto@libretti`—not both—to avoid registering duplicate `libretto` servers.

#### 2. Cursor (`.cursor/mcp.json`)

Copy [examples/clients/cursor/.cursor/mcp.json](examples/clients/cursor/.cursor/mcp.json) (and optional rules [examples/clients/cursor/.cursor/rules/libretto.mdc](examples/clients/cursor/.cursor/rules/libretto.mdc)), or click the **Add to Cursor** badge above:

```json
{
  "mcpServers": {
    "libretto": {
      "url": "https://librettocms.com/api/mcp"
    }
  }
}
```

#### 3. VS Code (`.vscode/mcp.json`)

VS Code uses top-level `"servers"` and requires `"type": "http"`. Copy [examples/clients/vscode/.vscode/mcp.json](examples/clients/vscode/.vscode/mcp.json) (and optional snippets [examples/clients/vscode/.vscode/libretto.code-snippets](examples/clients/vscode/.vscode/libretto.code-snippets)), or click the **Install in VS Code** badge above:

```json
{
  "servers": {
    "libretto": {
      "type": "http",
      "url": "https://librettocms.com/api/mcp"
    }
  }
}
```

#### 4. Claude Desktop & claude.ai

Open [Libretto CMS in the Claude directory](https://claude.ai/directory/libretto-cms). Click **Add**, then **Connect**. Sign in to Libretto, choose the site you want Claude to access and approve the connection for that site only.

For manual setup, open **Settings › Connectors**, add `https://librettocms.com/api/mcp` as a custom connector and complete OAuth 2.1 sign-in in your browser.

#### 5. Codex (`~/.codex/config.toml`)

Codex configures MCP servers in TOML. Copy [examples/clients/codex/config.toml](examples/clients/codex/config.toml) and export `LIBRETTO_MCP_TOKEN` from **Account › Agents**:

```toml
[mcp_servers.libretto]
url = "https://librettocms.com/api/mcp"
bearer_token_env_var = "LIBRETTO_MCP_TOKEN"
```

#### 6. Gemini CLI (`~/.gemini/settings.json`)

Gemini CLI uses `"httpUrl"`. Copy [examples/clients/gemini/settings.json](examples/clients/gemini/settings.json):

```json
{
  "mcpServers": {
    "libretto": {
      "httpUrl": "https://librettocms.com/api/mcp",
      "headers": {
        "Authorization": "Bearer ${LIBRETTO_MCP_TOKEN}"
      }
    }
  }
}
```

#### 7. Antigravity (`~/.gemini/antigravity/mcp_config.json`)

Antigravity uses `"serverUrl"`. Copy [examples/clients/antigravity/mcp_config.json](examples/clients/antigravity/mcp_config.json) and replace the token placeholder:

```json
{
  "mcpServers": {
    "libretto": {
      "serverUrl": "https://librettocms.com/api/mcp",
      "headers": {
        "Authorization": "Bearer <YOUR_LIBRETTO_MCP_TOKEN>"
      }
    }
  }
}
```

#### 8. Raw Streamable HTTP (`curl`)

Streamable HTTP requires **both** `Content-Type: application/json` and `Accept: application/json, text/event-stream`. Omitting `Accept` returns HTTP `406`. See [examples/clients/curl/quickstart.sh](examples/clients/curl/quickstart.sh):

```bash
curl -sS -X POST https://librettocms.com/api/mcp \
  -H "Authorization: Bearer $LIBRETTO_MCP_TOKEN" \
  -H "Content-Type: application/json" \
  -H "Accept: application/json, text/event-stream" \
  -d '{"jsonrpc":"2.0","id":1,"method":"tools/call","params":{"name":"site_context","arguments":{}}}'
```

### Eight Transactional MCP Tools

| Tool | Mode | Purpose |
| :--- | :---: | :--- |
| `site_context` | Read-only | Workspace overview, accessible sites, page index, design-system summary, and admin deep-links. |
| `discover_operations` | Read-only | Progressive schema discovery across Libretto's typed operations (pages, sections, DTCG tokens, themes, motion, print canvases, translations, collections, media). |
| `read_resources` | Read-only | Read structured site resources (`libretto://site/<siteId>/...`), pages, tokens, styles, translations, and revision history. |
| `dry_run_ops` | Read-only | Validate a full multi-operation batch against schemas, optimistic-concurrency revisions, and WCAG AA contrast checks without mutating draft state. |
| `apply_ops` | Draft write | Commit a validated batch as one named, atomically undoable step in History; never publishes live on its own. |
| `render_preview` | Read-only | Server-side desktop and mobile draft screenshots with scroll, crop, interaction (`click`/`focus`/`hover`), and timed motion captures. |
| `compare_reference` | Read-only | Pixel-diff a draft page or section against a reference image or public HTTPS page. |
| `report_issue` | Support | Open a structured ticket visible in **Account › Reports** when an operation is missing or rejected unexpectedly. |

### Examples, Prompts, Workflows & Evals

Explore the ready-to-run [`examples/`](examples/) directory:
- **Client configs:** [`examples/clients/`](examples/clients/) (Cursor MCP + `.mdc` rules, VS Code MCP + snippets, Codex TOML, Gemini CLI JSON, Antigravity JSON, `curl` quickstart).
- **8 starter prompts:** [`examples/prompts/`](examples/prompts/) (orientation, copy update, DTCG tokens, EN→IT translation, accessibility audit, CMYK PDF/X-4 poster, reference diff, client handover prep).
- **Multi-agent workflow:** [examples/workflows/multi-agent-concurrent-editing.md](examples/workflows/multi-agent-concurrent-editing.md) (Designer + Translator + QA using scoped revisions safely).
- **Deterministic evals:** [`examples/evals/`](examples/evals/) (10 eval specs with expected tool chains and refusal assertions).

### Inspect & Test Online (Glama)

Use the [Glama server listing](https://glama.ai/mcp/servers/InnestiDigital/libretto-plugins) to browse the local `libretto-files` server's tools and check its quality score, or view the [hosted connector](https://glama.ai/mcp/connectors/io.github.InnestiDigital/libretto) for the remote endpoint's 8 tools, uptime, and OAuth 2.1 status. You can test the server online with [MCP Inspector](https://glama.ai/mcp/inspector) using a separate test workspace (keep production credentials out of shared test profiles).

### What the Claude Code Plugin Adds (`libretto@libretti`)

Beyond the remote `libretto` MCP endpoint (connected via OAuth 2.1 by default), the plugin adds:

- the zero-dependency local `libretto-files` stdio server (`@librettocms/files-mcp`, Node 18+), which uploads images, PDFs, and videos from your machine into the Media library, font files (WOFF2/WOFF/TTF/OTF) into the site, and design-system files (Tokens Studio, W3C DTCG, Figma variables) directly into the site's design system;
- seven specialized skills that teach Claude how to work cleanly on Libretto:
  - `libretto-site-brief`: for a new site, gathers purpose, audience, tone, look, reference site, and logo before applying the design system;
  - `libretto-editing`: copy, styles, sections and presets, components, images, header and footer, menus, collections, translations, and motion—each step undoable on its own;
  - `libretto-design-system`: tokens, themes, variants, mixins, breakpoints, and fonts with built-in WCAG contrast verification;
  - `libretto-visual-check`: compares before/after pages with server screenshots (including scroll+crop, interactions, and timed captures) or Chrome on desktop and mobile;
  - `libretto-admin-browser`: for person-only actions (email settings, contrast sign-off without a contrast grant, files over 20 MB), opens the exact admin view in Chrome and guides you there;
  - `libretto-publish`: publishes, promotes a saved version, or rolls back to an earlier release—only when you say so;
  - `libretto-report-issue`: files a ticket for the Libretto team when something is missing or broken;
- step-by-step recipes (`plugins/libretto/reference/recipes/`) and generated operation docs (`plugins/libretto/reference/operations/`).

### Local Uploader CLI (`libretto-files` / `@librettocms/files-mcp`)

The zero-dependency uploader supports `--help`, `--version`, and `--doctor`:

```bash
node plugins/libretto/server/libretto-files.mjs --version
node plugins/libretto/server/libretto-files.mjs --help
LIBRETTO_MCP_TOKEN="<token>" node plugins/libretto/server/libretto-files.mjs --doctor
```

Once published to npm as `@librettocms/files-mcp`, you can also run `npx -y @librettocms/files-mcp --doctor`.

### Prerequisites (Plugin Install & Local Uploads)

- [Claude Code](https://code.claude.com/docs) (or any MCP client above) installed.
- A Libretto workspace and site with Content author, Designer, or Administrator access. Don't have one yet? [Create a free studio workspace at librettocms.com/register](https://librettocms.com/register).
- **Optional for remote `libretto` (uses OAuth 2.1); required for `libretto-files` and CI/token clients:** a scoped token created in **Account › Agents** (choose one site, selected sites, or every site, and 30 or 90 days lifetime).

The token acts for you, on the sites it reaches, with your role on each (never above your current role). With a multi-site token, the agent asks which site to work on unless you named it, passes `siteId` on every call, and every answer names the site back.

### Install the Claude Code Plugin

The step-by-step guide, from registration to the first prompt, is [Connect Agents to Libretto](https://docs.librettocms.com/start/connect-agent).

1. In Claude Code, add the marketplace:
   ```text
   /plugin marketplace add InnestiDigital/libretto-plugins
   ```
2. Install the plugin:
   ```text
   /plugin install libretto@libretti
   ```
3. The remote `libretto` server signs in via **OAuth 2.1** in your browser automatically. To enable local file uploads (`libretto-files`), paste your scoped token into **Token del sito Libretto / Libretto site token** (stored in the system keychain, never in a file). Leave **Indirizzo di Libretto / Libretto address** as `https://librettocms.com` unless you use a test install.
   To change settings later: `/plugin`, choose **libretto**, then **Configure**.
4. Restart Claude Code and type `/mcp`: `libretto` and `libretto-files` show as connected.

From a terminal the same steps are:

```bash
claude plugin marketplace add InnestiDigital/libretto-plugins
claude plugin install libretto@libretti
# Optional (required for local libretto-files uploads):
claude plugin configure libretto@libretti --values-stdin   # paste {"libretto_token":"<token>"} and press Ctrl-D
claude mcp list
```

With `--scope project` the marketplace and plugin apply to the project folder only.

### Environment Variables (CI, Scripts & Local Uploads)

`LIBRETTO_MCP_TOKEN` and `LIBRETTO_URL`, when set in the terminal your client starts from, take precedence over plugin settings.

**macOS (zsh).** Keep the token in the Keychain:
```bash
security add-generic-password -a "$USER" -s libretto-mcp-token -w   # paste the token when asked
echo 'export LIBRETTO_MCP_TOKEN="$(security find-generic-password -s libretto-mcp-token -w)"' >> ~/.zshrc
```

**Linux (bash).** `echo 'export LIBRETTO_MCP_TOKEN="<token>"' >> ~/.bashrc`

**Windows (PowerShell).** `[Environment]::SetEnvironmentVariable("LIBRETTO_MCP_TOKEN", "<token>", "User")`, then reopen PowerShell.

Test install override: `export LIBRETTO_URL="http://localhost:3000"`.

### Troubleshooting

- **HTTP 401:** Reconnect via OAuth 2.1 in your MCP client, or create a new token in **Account › Agents**, update `LIBRETTO_MCP_TOKEN` (or `/plugin configure libretto@libretti` in Claude Code), and restart your client.
- **`libretto-files` fails to connect:** GUI apps launched from the Dock/Finder do not inherit your shell `PATH`. Install Node.js **LTS** from [nodejs.org](https://nodejs.org) (installed to `/usr/local/bin`) or set `LIBRETTO_NODE` to a Node 18+ binary (`export LIBRETTO_NODE="$(command -v node)"`). On Windows, install Git for Windows (with Unix tools on `PATH`) or set `LIBRETTO_NODE=node`. Run `node plugins/libretto/server/libretto-files.mjs --doctor` to verify connectivity end-to-end.
- **Claude Desktop app environment variables:** Variables in `~/.zshrc` / `~/.bashrc` do not reach GUI apps. Use **Settings › Connectors** (OAuth 2.1) for remote editing, or configure the plugin token via `/plugin` › **libretto** › **Configure**.

### A First Prompt

```text
Use Libretto: on the Services page, update the "Restoration" section heading to "Architectural restoration".
Dry run first, show me what changes, and apply only if it is clean. Do not publish.
```

See all 8 starter prompts in [`examples/prompts/`](examples/prompts/).

### Reviewing a Draft Change

Ask your agent to include a link to **History** and the name of the saved step. On an eligible static page, choose **Review** on the latest visible agent step for that page. Switch between **Before** and **After** at the same width. **Edit current draft** opens the latest draft, which may include later edits. Reviewing a change does not publish it.

### Seeing the Result in Chrome

With the Claude in Chrome extension connected, Claude opens the draft preview and the admin editor in your Chrome, takes screenshots before and after (desktop and phone), and reports any mismatch. Sign in to the admin in that Chrome first: Claude never types passwords and never accepts a browser confirmation dialog. Without Chrome it uses the server's `render_preview` screenshots.

### Images & Fonts

Point your agent at a file on your computer ("put ~/Pictures/photo.jpg in the Restoration section"): `libretto-files` uploads it into Media (images, SVGs, PDFs, and videos up to 20 MB each), then the agent places it and writes alt text. Folders work too (50 files per call, skipping duplicates already in the library). Files over 20 MB or ZIP archives go up in **Admin › Media**. Fonts (WOFF2, WOFF, TTF, OTF) upload via `upload_font_file`, or import from Google Fonts via `font.addGoogle`.

### Feedback & Tickets

- **Private tenant issues / unexpected MCP refusals:** call `report_issue` (visible in **Account › Reports** with responses).
- **Public plugin bugs, client configs, examples, and feature requests:** open an issue in this repository using the issue templates.

### Revoke Access

In **Account › Agents**, open the token's "…" menu and choose **Revoke** (or revoke the OAuth grant immediately). Uninstall the plugin with `/plugin uninstall libretto@libretti` and remove `LIBRETTO_MCP_TOKEN` from your shell profile if set.

### Security & Role Guardrails

- **OAuth 2.1 + Scoped Tokens:** Remote endpoint supports OAuth 2.1 (PKCE S256) and revocable Bearer tokens.
- **Role Enforcement:** Content author edits texts, pages, sections, and collections; Designer also edits structure, languages, and settings; Administrator also edits the design system and integrations.
- **Visitor Privacy by Default:** Form submissions and member records are blocked by default on every token and OAuth grant (`token_visitor_data_denied`); a person can opt in per token in **Account › Agents**.
- **Person-Only Safeguards:** Email settings, people and tokens, deleting a site, and exporting form messages always require a person. Accepting low-contrast pairs requires an Administrator or an admin token with the explicit contrast grant enabled in **Account › Agents**.
- **Human-Gated Publishing:** Production releases go live or roll back only when a human confirms.

See [SECURITY.md](SECURITY.md) for vulnerability reporting and [CONTRIBUTING.md](CONTRIBUTING.md) for local checks.

### Repository Layout & Maintenance

```text
package.json                                 Zero-dependency @librettocms/files-mcp manifest
server.json                                  Official MCP Registry manifest (remote Streamable HTTP)
.claude-plugin/marketplace.json              the "libretti" marketplace, one plugin
plugins/libretto/.claude-plugin/plugin.json  plugin manifest and userConfig
plugins/libretto/.mcp.json                   libretto (OAuth 2.1 HTTP) and libretto-files (stdio)
plugins/libretto/server/libretto-files.mjs   zero-dependency local upload server (Node 18+)
plugins/libretto/server/run-node.sh          cross-platform Node 18+ launcher
plugins/libretto/skills/*/SKILL.md           seven Claude Code skills
plugins/libretto/reference/recipes/          hand-written multi-step recipes
plugins/libretto/reference/operations/         GENERATED from data/agent-registry.json
examples/                                    client configs, starter prompts, workflows, evals
data/agent-registry.json                     exported Libretto agent registry
scripts/check-names.mjs                      verifies op, door, resource, tool, place, and link names
scripts/test-libretto-files.mjs              unit & integration tests for libretto-files and CLI flags
```

```bash
node scripts/reference-from-registry.mjs --check
node scripts/check-names.mjs
node scripts/test-libretto-files.mjs
```

> Historical release notes (including the archived pre-core plugin line) live in [CHANGELOG.md](CHANGELOG.md).

---

## Italiano

**Libretto** ([librettocms.com/it/](https://librettocms.com/it/)) è il CMS agent-first e multi-tenant per studi di design e team web AI-native: unisce siti web strutturati, design system W3C DTCG, animazioni CSS/WAAPI dichiarative e impaginati di stampa **CMYK PDF/X-4** in un unico spazio di lavoro validato.

Gli agenti si connettono via **Streamable HTTP MCP** (`https://librettocms.com/api/mcp`) con accesso **OAuth 2.1** nel browser oppure con token Bearer limitati per sito. Ogni modifica finisce nella bozza come passo annullabile della Cronologia; il sito pubblico cambia solo quando decidi di pubblicare.

> **Inizia gratis per sempre:** [Crea uno spazio Studio Sandbox su librettocms.com/register](https://librettocms.com/register) — accesso immediato, 8 tool MCP, token W3C DTCG e Print Studio senza carta di credito.

### Connessione rapida (OAuth 2.1 e client MCP)

- **Claude Code (OAuth 2.1):** `claude mcp add --transport http libretto https://librettocms.com/api/mcp`
- **Plugin Claude Code (`libretto@libretti`):** usa OAuth 2.1 per il server remoto `libretto` e aggiunge `libretto-files` e le sette skill (`/plugin marketplace add InnestiDigital/libretto-plugins` poi `/plugin install libretto@libretti`). Scegli uno dei due metodi, non entrambi insieme.
- **Claude Desktop e claude.ai** — Apri [Libretto CMS nella directory di Claude](https://claude.ai/directory/libretto-cms). Fai clic su **Add**, poi su **Connect**. Accedi a Libretto, scegli il sito e autorizza Claude ad accedere solo a quel sito. Per la configurazione manuale, aggiungi `https://librettocms.com/api/mcp` in **Impostazioni › Connettori** e completa l'accesso OAuth 2.1 nel browser.
- **Cursor, VS Code, Codex, Gemini CLI, Antigravity e `curl`:** trovi gli esempi verificati in [`examples/clients/`](examples/clients/) e nella sezione inglese sopra (VS Code usa `"servers"` + `"type": "http"`; Codex usa TOML `~/.codex/config.toml`; `curl` richiede `Accept: application/json, text/event-stream`).

La guida passo passo, dalla registrazione al primo prompt, è [Connettere gli agenti a Libretto](https://docs.librettocms.com/it/start/connect-agent).

### Cosa contiene il plugin (`libretto@libretti`)

- il server MCP remoto `libretto` (`https://librettocms.com/api/mcp`, OAuth 2.1);
- il server locale `libretto-files` (`@librettocms/files-mcp`, Node 18+, senza dipendenze) per caricare media, font (WOFF2/WOFF/TTF/OTF) e design system (Tokens Studio, W3C DTCG, variabili di Figma); verifica il collegamento con `node plugins/libretto/server/libretto-files.mjs --doctor`;
- sette skill: `libretto-site-brief`, `libretto-editing`, `libretto-design-system`, `libretto-visual-check`, `libretto-admin-browser`, `libretto-publish`, `libretto-report-issue`;
- le ricette passo passo (`plugins/libretto/reference/recipes/`), il riferimento generato (`plugins/libretto/reference/operations/`) e gli esempi in [`examples/`](examples/).

### Revisione bozza, Chrome, Media e Ticket

- Chiedi all'agente il link alla **Cronologia** e il nome della modifica salvata: scegli **Confronta** sull'ultimo intervento visibile per passare da **Prima** a **Dopo** alla stessa larghezza.
- Con l'estensione Claude in Chrome puoi controllare anteprime e admin nel browser senza cedere password; senza Chrome vengono usati gli screenshot server `render_preview`.
- I file fino a 20 MB si caricano con `libretto-files`; file oltre 20 MB o ZIP si caricano in **Admin › Media**.
- Per problemi sul tuo sito o rifiuti inattesi usa `report_issue` (visibile in **Account › Segnalazioni**).

### Sicurezza e ruoli

- **Ruoli rispettati:** Content author, Designer e Administrator agiscono sempre nei limiti del tuo ruolo.
- **Privacy dei visitatori di base:** messaggi dei moduli e dati dei membri sono bloccati di default su ogni token e concessione OAuth (`token_visitor_data_denied`); una persona può attivarli sul singolo token in **Account › Agenti**.
- **Operazioni riservate alle persone:** email del sito, gestione utenti/token, eliminazione siti ed esportazione messaggi richiedono sempre una persona. La pubblicazione live avviene solo su conferma esplicita.

Per le note di versione storiche (inclusa la linea archiviata per il motore precedente) vedi [CHANGELOG.md](CHANGELOG.md).

## Companion Open-Source Tools

More zero-dependency and offline utilities under [github.com/InnestiDigital](https://github.com/InnestiDigital): [libretto-agent-skills](https://github.com/InnestiDigital/libretto-agent-skills) (7 portable skills), [create-libretto](https://github.com/InnestiDigital/create-libretto) (offline MCP config helper), [libretto-client](https://github.com/InnestiDigital/libretto-client) (read-only delivery API SDK), [libretto-migrations](https://github.com/InnestiDigital/libretto-migrations) (WordPress/Webflow/Sanity draft planner), [libretto-sanity-savings-audit](https://github.com/InnestiDigital/libretto-sanity-savings-audit), and [pdfx4-check](https://github.com/InnestiDigital/pdfx4-check) (14-rule PDF/X-4 checker).

## License

MIT, see [LICENSE](LICENSE).
