# Libretto — Agent-First CMS MCP Server & Claude Code Plugin

[![Libretto MCP server](https://glama.ai/mcp/servers/InnestiDigital/libretto-plugins/badges/score.svg)](https://glama.ai/mcp/servers/InnestiDigital/libretto-plugins)

[English](#english) · [Italiano](#italiano) · [Create a free studio workspace](https://librettocms.com/register) · [Docs](https://docs.librettocms.com/start/connect-claude)

---

## English

**Libretto** ([librettocms.com](https://librettocms.com)) is an agent-first, multi-tenant visual CMS for design studios and AI-native web teams—unifying structured web authoring, W3C DTCG design systems, declarative motion, and guardrailed **CMYK PDF/X-4** print canvases in one validated workspace.

Agents connect over **Streamable HTTP MCP** (`https://librettocms.com/api/mcp`) using **OAuth 2.1** browser sign-in or scoped workspace Bearer tokens. Every edit is schema-validated, dry-runnable, visually previewed, and recorded as an atomically undoable step in revision history. Changes land in draft; the public site changes only when a person publishes.

> **Start free forever:** [Create a Studio Sandbox workspace at librettocms.com/register](https://librettocms.com/register) — instant console entry, full 8-tool MCP access, W3C DTCG design tokens, and Print Studio Compose with no credit card required.

### Quick Connect (Remote MCP over OAuth 2.1)

**Claude Code (1-line OAuth 2.1 setup):**

```bash
claude mcp add --transport http libretto https://librettocms.com/api/mcp
```

**Cursor, VS Code, Codex, or any Streamable HTTP MCP client (`mcp.json`):**

```json
{
  "mcpServers": {
    "libretto": {
      "url": "https://librettocms.com/api/mcp"
    }
  }
}
```

**Claude Desktop & claude.ai:** open **Settings › Connectors**, add `https://librettocms.com/api/mcp`, and sign in with your Libretto account in the browser.

### Eight Transactional MCP Tools

Instead of exposing hundreds of bloated tool definitions into LLM context, Libretto exposes **8 composable tools** backed by progressive schema discovery and atomic transactional batches:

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

### Inspect & Test Online (Glama)

Use the [Glama server listing](https://glama.ai/mcp/servers/InnestiDigital/libretto-plugins) to browse the local `libretto-files` server's tools and check its quality score, or view the [hosted connector](https://glama.ai/mcp/connectors/io.github.InnestiDigital/libretto) for the remote endpoint's 8 tools, uptime, and OAuth 2.1 status. You can test the server online with [MCP Inspector](https://glama.ai/mcp/inspector) using a separate test workspace (keep production credentials out of shared test profiles).

### What the Claude Code Plugin Adds (`libretto@libretti`)

This repository also ships the official **Libretto 1.x Claude Code plugin** (sites on the older engine keep version `0.5.x`). Beyond the remote `libretto` MCP endpoint, the plugin adds:

- the lightweight local `libretto-files` stdio server, which uploads images, PDFs, and videos from your machine into the Media library, font files (WOFF2/WOFF/TTF/OTF) into the site, and design-system files (Tokens Studio, W3C DTCG, Figma variables) directly into the site's design system (requires Node 18+);
- seven specialized skills that teach Claude how to work cleanly on Libretto:
  - `libretto-site-brief`: for a new site, gathers purpose, audience, tone, look, reference site, and logo before applying the design system;
  - `libretto-editing`: copy, styles, sections and presets, components, images, header and footer, menus, collections, translations, and motion—each step undoable on its own;
  - `libretto-design-system`: tokens, themes, variants, mixins, breakpoints, and fonts with built-in WCAG contrast verification;
  - `libretto-visual-check`: compares before/after pages with server screenshots (including scroll+crop, interactions, and timed captures) or Chrome on desktop and mobile;
  - `libretto-admin-browser`: for person-only actions (email settings, contrast sign-off without a contrast grant, files over 20 MB), opens the exact admin view in Chrome and guides you there;
  - `libretto-publish`: publishes, promotes a saved version, or rolls back to an earlier release—only when you say so;
  - `libretto-report-issue`: files a ticket for the Libretto team when something is missing or broken;
- step-by-step recipes (`plugins/libretto/reference/recipes/`) and generated operation docs (`plugins/libretto/reference/operations/`).

### Prerequisites (Plugin Install)

- [Claude Code](https://code.claude.com/docs) installed.
- A Libretto site on the core engine and an account with access as Content author, Designer, or Administrator. Don't have a workspace yet? [Create a free studio workspace at librettocms.com/register](https://librettocms.com/register).
- A scoped token (for `libretto-files` and token-based CLI sessions). In the admin, open **Account › Agents**, name the token (for example `Claude Code, laptop`), choose what it reaches (one site, selected sites, or every site in your workspace) and its lifetime (30 or 90 days), and copy the token once.

The token acts for you, on the sites it reaches, with your role on each (never above your current role). With a multi-site token, Claude asks which site to work on unless you named it, names the site on every call, and every answer names it back.

### Install the Claude Code Plugin

The step-by-step guide, from registration to the first prompt, is [Connect Claude to Libretto](https://docs.librettocms.com/start/connect-claude).

1. In Claude Code, add the marketplace:
   ```
   /plugin marketplace add InnestiDigital/libretto-plugins
   ```
2. Install the plugin:
   ```
   /plugin install libretto@libretti
   ```
3. Claude Code asks for the plugin's two settings. In **Token del sito Libretto / Libretto site token**, paste the token: it is stored in the system keychain, never in a file. Leave **Indirizzo di Libretto / Libretto address** as `https://librettocms.com` unless you use a test install.
   If it does not ask, or to change them later: `/plugin`, choose Libretto, then **Configure**.
4. Restart Claude Code and type `/mcp`: `libretto` and `libretto-files` show as connected.

From a terminal the same steps are:

```bash
claude plugin marketplace add InnestiDigital/libretto-plugins
claude plugin install libretto@libretti
claude plugin configure libretto@libretti --values-stdin   # paste {"libretto_token":"<token>"} and press Ctrl-D
claude mcp list                                            # libretto: ✔ Connected
```

With `--scope project` the marketplace and the plugin apply to the project folder only.

### Or: Environment Variables

`LIBRETTO_MCP_TOKEN` and `LIBRETTO_URL`, when set in the terminal Claude Code starts from, take precedence over the plugin settings. Use them on a shared computer, in a script, or to try another install without touching the configuration.

**macOS (zsh).** Keep the token in the Keychain:
```bash
security add-generic-password -a "$USER" -s libretto-mcp-token -w   # paste the token when asked
echo 'export LIBRETTO_MCP_TOKEN="$(security find-generic-password -s libretto-mcp-token -w)"' >> ~/.zshrc
```

**Linux (bash).** `echo 'export LIBRETTO_MCP_TOKEN="<token>"' >> ~/.bashrc`

**Windows (PowerShell).** `[Environment]::SetEnvironmentVariable("LIBRETTO_MCP_TOKEN", "<token>", "User")`, then reopen PowerShell.

A test install: `export LIBRETTO_URL="http://localhost:3000"`.

### In the Claude Desktop App

The desktop app reads the token only from the plugin settings (or connects via OAuth 2.1 under **Settings › Connectors**). A variable in `~/.zshrc` or `~/.bashrc` does not reach an app opened from the Dock, Finder, or the Start menu: it is only for Claude Code started from a terminal. In the app, type `/plugin`, choose **libretto**, then **Configure**, and paste the token; or, in a terminal, `claude plugin configure libretto@libretti --values-stdin` with `{"libretto_token":"<token>"}`. Then start a new session.

### If the Connection Answers 401

The token is wrong, expired, revoked, or was made before your Libretto was reset. Make a new one in the admin, in **Account › Agents**, replace it in the plugin settings (`/plugin configure libretto@libretti`, or `/plugin` › **libretto** › **Configure** in the desktop app) and start a new session. If you use `LIBRETTO_MCP_TOKEN` in a terminal, replace it there: it wins.

### If `libretto-files` Does Not Connect

`libretto` works but `libretto-files` shows as not connected (in the desktop app: "connection failed"), and Claude cannot upload images or fonts: the plugin cannot find Node.js. An app opened from the Dock or Finder does not see your terminal's `PATH`. The plugin also looks where Homebrew, the nodejs.org installer, nvm, Volta, fnm, mise, and asdf usually put Node; if it still finds none:

- install the **LTS** from [nodejs.org](https://nodejs.org) (it goes to `/usr/local/bin`, where the plugin always finds it), then restart the app;
- or, if you start Claude Code from a terminal, set `LIBRETTO_NODE` to the path of a Node 18 or later (`export LIBRETTO_NODE="$(command -v node)"`).

**Windows.** The plugin starts `libretto-files` with `sh`, which is there when Git for Windows is installed with its Unix tools on the `PATH`. Otherwise set the user variable `LIBRETTO_NODE` to `node` once (`[Environment]::SetEnvironmentVariable("LIBRETTO_NODE", "node", "User")`) and reopen the app.

### A First Prompt

```
Use Libretto: on the Services page, update the "Restoration" section heading to "Architectural restoration".
Dry run first, show me what changes, and apply only if it is clean. Do not publish.
```

Claude reads the page, builds the change, validates it with `dry_run_ops`, applies it with `apply_ops`, and inspects the visual preview; the change is one step of History, which Claude can undo while it is the newest. Publish when you are ready (or ask Claude: "publish").

### Reviewing a draft change

Ask your agent to include a link to **History** and the name of the saved step. On an eligible static page, choose **Review** on the latest visible agent step for that page. Switch between **Before** and **After** at the same width. **Edit current draft** opens the latest draft, which may include later edits. Reviewing a change does not publish it.

### Seeing the Result in Chrome

With the Claude in Chrome extension connected, Claude opens the draft preview and the admin editor in your Chrome, takes screenshots before and after (desktop and phone), and reports any mismatch. Sign in to the admin in that Chrome first: Claude never types passwords and never accepts a browser confirmation dialog. It looks without touching anything; when something is yours to do, it opens the admin place for it and tells you what to do, but you press the button. Without Chrome it uses the server's `render_preview` screenshots.

### Images & Fonts

Point Claude at a file on your computer ("put ~/Pictures/photo.jpg in the Restoration section"): the `libretto-files` server uploads it into the Media library (images, SVGs, PDFs, and videos up to 20 MB each), then Claude places it and writes its alt text. A whole folder works too ("upload the photos in ~/Pictures/site"): Claude uploads them 50 at a time, skips files already in the library, and reports any refusal. A file over 20 MB or a ZIP you upload yourself in **Admin › Media**, then give Claude the file name. Fonts work the same way: Claude uploads a WOFF2, WOFF, TTF, or OTF file you hold the licence for, or adds a Google Fonts family.

### Tickets

When Libretto cannot do something, refuses a change that looks right, or gets it wrong, Claude opens a ticket for the Libretto team (visible in **Account › Reports**, with responses) and gives you its id.

### Revoke the Token

In the admin, **Account › Agents**: in the token's "…" menu, choose **Revoke**. It stops working at once. Then uninstall the plugin with `/plugin uninstall libretto@libretti` (which also removes the stored token) and, if you set it, remove `LIBRETTO_MCP_TOKEN` from your shell profile. A token also stops working when it expires, when you lose access to the site, or when your role changes to one without agent access.

### Security & Role Guardrails

- **OAuth 2.1 + Scoped Tokens:** Claude Desktop, claude.ai, Claude Code, and other Streamable HTTP clients can connect directly to `https://librettocms.com/api/mcp` via OAuth 2.1 browser consent or revocable Bearer tokens.
- **Role Enforcement:** Agents only perform actions permitted by your role on each site: Content author edits texts, pages, sections, and collections; Designer also edits structure, languages, and settings; Administrator also edits the design system and integrations.
- **Visitor Privacy by Default:** Form submissions and member records are blocked by default on every token and OAuth grant (`token_visitor_data_denied`): a person can opt in per token in **Account › Agents**.
- **Person-Only Safeguards:** Email settings (Settings › Email), people and tokens (Account), deleting a site, and exporting form messages always require a person. Accepting low-contrast pairs (Editor › Checks) requires an Administrator or an admin token with the explicit contrast grant enabled in **Account › Agents**.
- **Human-Gated Publishing:** Agents edit drafts and preview results; production releases go live or roll back only when you say so.

### How It Is Built

The layout follows the Claude Code plugin specification and the Official MCP Registry (`server.json`):

- Plugins reference: https://code.claude.com/docs/en/plugins-reference
- Plugin marketplaces: https://code.claude.com/docs/en/plugin-marketplaces
- MCP & `${VAR:-default}` expansion: https://code.claude.com/docs/en/mcp
- Skills: https://code.claude.com/docs/en/skills

```
server.json                                Official MCP Registry manifest (remote Streamable HTTP endpoint)
.claude-plugin/marketplace.json            the "libretti" marketplace, one plugin
plugins/libretto/.claude-plugin/plugin.json  manifest and userConfig (libretto_token, sensitive; libretto_url)
plugins/libretto/.mcp.json                 libretto (HTTP) and libretto-files (stdio)
plugins/libretto/server/libretto-files.mjs the local upload server, no dependencies
plugins/libretto/server/run-node.sh        starts it with Node 18+ wherever Node is installed (sh, or node on Windows)
plugins/libretto/skills/*/SKILL.md         the seven skills
plugins/libretto/reference/recipes/        hand-written recipes, one per job
plugins/libretto/reference/operations/     GENERATED from data/agent-registry.json by scripts/reference-from-registry.mjs
data/agent-registry.json                   what core offers an agent: tools, ops, doors, person-only acts, resources
scripts/check-names.mjs                    fails on any op, door, or resource the plugin names that the registry lacks
```

The servers read `${LIBRETTO_MCP_TOKEN:-${user_config.libretto_token}}` and `${LIBRETTO_URL:-${user_config.libretto_url}}`: the environment wins, the plugin settings are the fallback. No secret is stored in this repository.

Maintenance:

```bash
# in a Libretto checkout: npx tsx scripts/agent-registry.ts --out /tmp/agent-registry.json
node scripts/reference-from-registry.mjs --sync /tmp/agent-registry.json   # copy the registry into data/, regenerate reference/operations
node scripts/reference-from-registry.mjs --check                          # fails when reference/operations is stale
node scripts/check-names.mjs                                              # fails on a name the registry lacks, or a broken link
node scripts/test-libretto-files.mjs                                      # the launcher, path resolution, uploads against a fake Libretto
claude plugin validate .
```

---

## Italiano

**Libretto** ([librettocms.com/it/](https://librettocms.com/it/)) è il CMS agent-first e multi-tenant per studi di design e team web AI-native: unisce siti web strutturati, design system W3C DTCG, animazioni dichiarative e impaginati di stampa **CMYK PDF/X-4** in un unico spazio di lavoro validato.

Questo plugin (1.x) collega Claude Code a un sito Libretto sul motore core (per i siti sul motore precedente resta la versione 0.5.x). Ogni modifica via MCP viene controllata, registrata nella Cronologia e si può annullare in un passo. Le modifiche finiscono nella bozza; il sito pubblico cambia solo quando decidi di pubblicare.

> **Inizia gratis per sempre:** [Crea uno spazio Studio Sandbox su librettocms.com/register](https://librettocms.com/register) — accesso immediato, 8 tool MCP, token W3C DTCG e Print Studio senza carta di credito.

Chiedi all’agente il link alla **Cronologia** e il nome della modifica salvata. Se la pagina statica consente il confronto, seleziona **Confronta** sull’ultimo intervento visibile dell’agente per quella pagina. Passa da **Prima** a **Dopo** alla stessa larghezza. **Modifica la bozza attuale** apre la bozza più recente, comprese eventuali modifiche successive. Il confronto non pubblica nulla.

### Connessione rapida (MCP remoto via OAuth 2.1)

```bash
claude mcp add --transport http libretto https://librettocms.com/api/mcp
```

Su Claude Desktop e claude.ai puoi aggiungere `https://librettocms.com/api/mcp` direttamente in **Impostazioni › Connettori** e approvare l'accesso OAuth 2.1 nel browser.

### Cosa contiene il plugin

- il server MCP `libretto`, che si collega a `https://librettocms.com/api/mcp` con il tuo token;
- il piccolo server locale `libretto-files`, che carica nella libreria Media le immagini, i PDF e i video che hai sul computer, i file dei font nel sito e un file del design system (Tokens Studio, DTCG, variabili di Figma) nel design system del sito (serve Node 18 o successivo);
- sette skill che insegnano a Claude come lavorare su Libretto:
  - `libretto-site-brief`: per un sito nuovo, chiede prima lo scopo, il pubblico, il tono, lo stile, un sito di riferimento e il logo, e poi applica lo stile scelto;
  - `libretto-editing`: testi, stili, sezioni e preset, componenti, immagini, header e footer, menu, collezioni, traduzioni, animazioni; ogni passo si annulla da solo;
  - `libretto-design-system`: token, temi, varianti, mixin, breakpoint e font, con il controllo del contrasto che segnala i testi poco leggibili;
  - `libretto-visual-check`: guarda la pagina prima e dopo, con gli screenshot del server (anche con scroll, interazioni e catture temporizzate) o in Chrome, su desktop e telefono;
  - `libretto-admin-browser`: quando una cosa spetta a una persona (le impostazioni email, un contrasto da accettare senza permesso dedicato, un file oltre i 20 MB), apre nel tuo Chrome il punto dell'admin dove farla e ti dice cosa fare; controlla anche il sito pubblico;
  - `libretto-publish`: pubblicare, rendere live una versione salvata o tornare a una precedente, solo quando lo dici tu;
  - `libretto-report-issue`: apre una segnalazione per il team di Libretto quando qualcosa manca o non funziona;
- le ricette passo passo (`plugins/libretto/reference/recipes/`) e il riferimento di tutte le operazioni (`plugins/libretto/reference/operations/`).

### Cosa serve

- [Claude Code](https://code.claude.com/docs) installato.
- Un sito Libretto sul motore core, e un account con accesso al sito come Content author, Designer o Administrator. Non hai ancora uno spazio? [Crea uno spazio studio gratuito su librettocms.com/register](https://librettocms.com/register).
- Un token. Nell'admin apri **Account › Agenti**, dai un nome al token (per esempio `Claude Code, portatile`), scegli per cosa vale (un sito, i siti che scegli o tutti i siti del tuo spazio di lavoro, anche quelli creati dopo) e la durata (30 o 90 giorni), e copia il token: viene mostrato una volta sola.

Il token agisce per te, sui siti che raggiunge, con il tuo ruolo su ciascuno (mai più alto di quello che hai oggi). Con un token di più siti, Claude ti chiede su quale lavorare se non l'hai detto, indica il sito a ogni chiamata e ogni risposta lo ripete.

### Installazione

La guida passo passo, dall'invito al primo prompt, è [Connettere Claude a Libretto](https://docs.librettocms.com/it/start/connect-claude).

1. Apri Claude Code e aggiungi il marketplace:
   ```
   /plugin marketplace add InnestiDigital/libretto-plugins
   ```
2. Installa il plugin:
   ```
   /plugin install libretto@libretti
   ```
3. Claude Code chiede le due impostazioni del plugin. In **Token del sito Libretto** incolla il token: viene salvato nel portachiavi del sistema, mai in un file. Lascia **Indirizzo di Libretto** com'è (`https://librettocms.com`), a meno che tu non usi un'installazione di prova.
   Se non te le chiede, o per cambiarle dopo: `/plugin`, scegli Libretto, poi **Configure**.
4. Riavvia Claude Code e scrivi `/mcp`: `libretto` e `libretto-files` devono risultare connessi.

Da terminale gli stessi passi sono:

```bash
claude plugin marketplace add InnestiDigital/libretto-plugins
claude plugin install libretto@libretti
claude plugin configure libretto@libretti --values-stdin   # incolla {"libretto_token":"<token>"} e premi Ctrl-D
claude mcp list                                            # libretto: ✔ Connected
```

Con `--scope project` marketplace e plugin valgono solo per la cartella del progetto.

### In alternativa: variabili d'ambiente

`LIBRETTO_MCP_TOKEN` e `LIBRETTO_URL`, se impostate nel terminale da cui parte Claude Code, hanno la precedenza sulle impostazioni del plugin. Servono per un computer condiviso, uno script o per provare un'altra installazione senza toccare la configurazione.

**macOS (zsh).** Tieni il token nel Portachiavi:
```bash
security add-generic-password -a "$USER" -s libretto-mcp-token -w   # incolla il token quando lo chiede
echo 'export LIBRETTO_MCP_TOKEN="$(security find-generic-password -s libretto-mcp-token -w)"' >> ~/.zshrc
```

**Linux (bash).** `echo 'export LIBRETTO_MCP_TOKEN="<token>"' >> ~/.bashrc`

**Windows (PowerShell).** `[Environment]::SetEnvironmentVariable("LIBRETTO_MCP_TOKEN", "<token>", "User")`, poi riapri PowerShell.

Un'installazione di prova: `export LIBRETTO_URL="http://localhost:3000"`.

### Nell'app desktop di Claude

L'app desktop legge il token solo dalle impostazioni del plugin. Una variabile in `~/.zshrc` o `~/.bashrc` non arriva a un'app aperta dal Dock, dal Finder o dal menu Start: serve solo per Claude Code avviato da un terminale. Nell'app scrivi `/plugin`, scegli **libretto**, poi **Configure**, e incolla il token; oppure, in un terminale, `claude plugin configure libretto@libretti --values-stdin` con `{"libretto_token":"<token>"}`. Poi apri una nuova sessione.

### Se la connessione dà 401

Il token è sbagliato, scaduto, revocato o creato prima che il tuo Libretto venisse azzerato. Creane uno nuovo nell'admin, in **Account › Agenti**, sostituiscilo nelle impostazioni del plugin (`/plugin configure libretto@libretti`, o `/plugin` › **libretto** › **Configure** nell'app desktop) e apri una nuova sessione. Se usi `LIBRETTO_MCP_TOKEN` in un terminale, sostituiscilo lì: vale di più.

### Se `libretto-files` non si collega

`libretto` funziona ma `libretto-files` risulta non collegato (nell'app desktop: "connessione fallita"), e Claude non riesce a caricare immagini o font: il plugin non trova Node.js. Un'app aperta dal Dock o dal Finder non vede il `PATH` del terminale. Il plugin cerca Node anche dove lo mettono di solito Homebrew, l'installer di nodejs.org, nvm, Volta, fnm, mise e asdf; se non lo trova:

- installa la versione **LTS** da [nodejs.org](https://nodejs.org) (va in `/usr/local/bin`, dove il plugin la trova sempre), poi riavvia l'app;
- oppure, se avvii Claude Code da un terminale, imposta `LIBRETTO_NODE` con il percorso di un Node 18 o successivo (`export LIBRETTO_NODE="$(command -v node)"`).

**Windows.** Il plugin avvia `libretto-files` con `sh`, che c'è se hai installato Git for Windows con i suoi strumenti Unix nel `PATH`. Altrimenti imposta una volta la variabile utente `LIBRETTO_NODE` a `node` (`[Environment]::SetEnvironmentVariable("LIBRETTO_NODE", "node", "User")`) e riapri l'app.

### Un primo prompt

```
Usa Libretto: nella pagina Servizi cambia il titolo della sezione "Restauro" in "Restauro conservativo".
Fai prima un dry run, mostrami cosa cambia e applica solo se è tutto a posto. Non pubblicare.
```

Claude legge la pagina, prepara la modifica, la prova, la applica e la guarda; la modifica è un passo della Cronologia, che Claude può annullare finché è l'ultimo. Pubblica quando vuoi (anche chiedendolo a Claude: "pubblica").

### Vedere il risultato in Chrome

Con l'estensione Claude in Chrome collegata, Claude apre l'anteprima della bozza e l'editor dell'admin nel tuo Chrome, fa gli screenshot prima e dopo (desktop e telefono) e ti dice cosa non corrisponde. Prima entra nell'admin in quel Chrome: Claude non scrive mai password e non accetta finestre di conferma del browser. Guarda senza toccare niente; quando una cosa spetta a te, apre il punto dell'admin dove farla e ti dice cosa fare, ma il pulsante lo premi tu. Senza Chrome usa gli screenshot del server.

### Immagini

Indica a Claude il file sul tuo computer ("metti la foto ~/Immagini/foto.jpg nella sezione Restauro"): il server `libretto-files` la carica nella libreria Media (immagini, SVG, PDF e video fino a 20 MB l'uno), poi Claude la usa e scrive il testo alternativo. Anche una cartella intera ("carica le foto di ~/Immagini/cantiere"): Claude le carica a gruppi di 50, salta quelle già nella libreria e ti dice quali non sono passate. Un file più grande di 20 MB o uno ZIP lo carichi tu, in **Media**; poi dici a Claude il nome del file. Lo stesso per i font: Claude carica un file WOFF2, WOFF, TTF o OTF di cui hai la licenza, e importa una famiglia da Google Fonts.

### Segnalazioni

Quando Libretto non sa fare qualcosa, rifiuta una modifica che sembra corretta o sbaglia, Claude apre una segnalazione per il team di Libretto (la vedi in **Account › Segnalazioni**, con le loro risposte) e te ne dà il numero.

### Revocare il token

Nell'admin, **Account › Agenti**: nel menu «…» del token scegli **Revoca**. Smette di funzionare subito. Poi disinstalla il plugin con `/plugin uninstall libretto@libretti` (toglie anche il token salvato) e, se l'avevi impostata, togli `LIBRETTO_MCP_TOKEN` dal profilo della shell. Il token smette di funzionare anche quando scade, quando perdi l'accesso al sito o quando il tuo ruolo cambia in uno senza accesso agli agenti.

### Limiti

- Questo plugin è per Claude Code (include il server locale `libretto-files`). Su Claude Desktop e claude.ai puoi collegare Libretto direttamente come connettore MCP remoto con login OAuth 2.1 puntando a `https://librettocms.com/api/mcp` e approvando l'accesso nel browser.
- Claude fa quello che il tuo ruolo permette sul sito: un Content author cambia testi, pagine, sezioni e collezioni; un Designer anche la struttura, le lingue e le impostazioni; un Administrator anche il design system e le integrazioni. Un rifiuto dice chi può farlo.
- I messaggi dei moduli e i dettagli dei membri sono bloccati di base su ogni token e connessione OAuth (`token_visitor_data_denied`): una persona può attivarli sul singolo token in **Account › Agenti**.
- Alcune cose le fa solo una persona, qualunque sia il ruolo: le impostazioni email del sito (Impostazioni › Email), le persone e i token (Account), eliminare un sito, esportare i messaggi dei moduli. Accettare un contrasto poco leggibile (Editor › Controlli) spetta a un amministratore, oppure a un token da amministratore con il permesso contrasto abilitato in **Account › Agenti**. Claude ti dà il link.
- Claude pubblica o torna indietro solo quando lo dici tu.

## License

MIT, see [LICENSE](LICENSE).
