# Changelog

## Unreleased

- The skills read a page's status in the `pages` resource and the site's name where each answer gives it. They looked for both in the wrong place in `site_context`.
- They say what is true of publishing at a set time: the door exists, and new schedules are paused today.

## [1.2.4] - 2026-12-23

- `upload_media_files` skips the files already in Media again, and again refuses a folder larger than the space left. Libretto lists its resources as paths under `resourceBase`; the uploader looked for full addresses, found none and uploaded everything twice. It reads both forms.
- When it cannot check for duplicates, the answer says so in a `note`.

## [1.2.3] - 2026-12-23

- `upload_media_file` (with `replaces`) and `import_design_file` take `baseRevisions`, what the agent read, and send them unchanged with the dry run and the write, so Libretto refuses to replace an edit made since (`stale_revision`). They were always sent empty, which Libretto accepts without a check.
- A replacement without them still goes through, as before, and its answer now carries a `warning`.

## [1.2.2] - 2026-12-17

- Updated the operation reference from CMS `c7077053c`, including `settings.setParentChrome` and `settings.setBlockReveal`.
- Added guidance for reviewing agent edits in History and verifying responsive corrections against the current draft.
- Included the Libretto Accento icon and linked to the privacy notice.
- The eight remote tool inputs and the connection settings are unchanged.

## [1.2.1] - 2026-12-13

- The GitHub release refreshed the operation registry and linked to self-service workspace registration. The plugin and MCP manifests still reported 1.2.0.

## [1.2.0] - 2026-12-07

Synced with `splash-cms` `5ca551b67` (2026-12-07):

- **Site brief (new skill `libretto-site-brief`, recipe `site-brief.md`):** a new site in a workspace that holds new sites to a brief starts unpublished, and an agent's writes other than the brief's own are refused with `brief.incomplete` until the person has answered: what the site is for (the site description), who it is for, two or three tones, a look picked after opening its example page, a site they like (or none) and the logo (or none yet). The skill asks one answer at a time from the `brief` read's catalogue, records them with `settings.setGeneral` and the new op `guideline.setBrief`, then adds the look's fonts and sends its token batch (`brief.apply`). Existing sites, copies and imports hold no brief. `site_context.brief` says the state; the person can answer in Admin › Settings › Brief.
- **Registry & reference:** 8 tools, 168 ops, 36 doors, 10 person-only acts, 49 resources, 353 codes. Added `guideline.setBrief`, the unlisted `brief` read, the place `settings.brief` and the code `brief.incomplete`. The dump now names every read (`reads`), listed or not, and `check-names` accepts an unlisted read (`brief`, `mixin`).
- **Routing:** `libretto-editing` sends a new site and a `brief.incomplete` refusal to the new skill; the README lists seven skills.

## [1.1.0] - 2026-12-06

Synced with `splash-cms` `6de7fceaf` (2026-12-05):

- **Registry & reference:** 8 tools, 166 ops, 36 doors, 10 person-only acts, 49 resources, 339 codes. Added `font.addFaces` (not offered directly; sent by `font.addGoogle`), `contrast.acceptRequest` door, and discovery words `split`, `letters`, `stagger`, `spy`, `current`. Unlisted `mixin/<key>` single-mixin read documented.
- **Contrast report-only (Q180) & agent contrast grant (Q178):** writes now save as written and report failing/unmeasurable pairs as warning findings (`contrast.fails`, `contrast.unverifiable`, `contrast.uncorrectable`, `contrast.item`) instead of blocking or auto-correcting. `contrast.bypass`, `component.acceptContrast` (now supporting layouts and backdrop wildcard `text: "*"`) and `contrast.acceptRequest` can be run by an admin agent whose token holds the contrast grant (Account › Agents).
- **Preview captures (`render_preview`):** added timed captures (`at: { timeline, ms }`), pre-capture steps (`interact`: click/focus/hover), and `scroll` + `crop` together. Documented `mode: "audit"` (axe-core WCAG A/AA) and that `shader` widgets render their CSS fallback in server captures.
- **Motion, typography, shaders & headers:** documented list-item motion (`itemPart` + `each`/`slot`), `reducedMotion: "print"`, breakpoint-scoped scroll trigger ranges (`trigger.scope`), split-text motion (`split`, `splitRandom`, `splitValues`, `stagger.share`), header/footer/layout states inside `component.edit`, responsive conditional line breaks (`{ br: true, when/unless }`), WebGL fragment `shader` widgets (`--sh-<param>`), Google Fonts `subsets`, scroll-spy (`data-spy` + `--spy-offset` + `s:current`), `page.setLayout` `theme`, and the `theme.set` + `beneath: true` header-fade recipe.
- **Canvases cleanup:** removed outdated `brand.*` / `brand-studio` limitation copy from `libretto-editing` and pointed to the shipped canvas ops (`format.*`, `outputProfile.*`, `surface.*`, `view.*`, `output.check`, `output.render`).

## 1.0.0

For Libretto sites on the core engine only. Sites on the old engine keep the 0.5.x line, which this release does not replace: never install both for one site.

### What changes for an agent

- **Eight tools.** `site_context`, `discover_operations`, `read_resources`, `apply_ops`, `dry_run_ops`, `render_preview`, `compare_reference`, `report_issue`. The job tools and the old tool names are gone; an old op name is refused with `operation_not_on_core`, which names the op or door to use.
- **The batch.** `requestId`, `baseRevisions`, `message` and `operations` at the top level. Only the leaf paths the batch writes are judged: copy `site_context.baseRevisions` and lay each write's `revisions` over it. A part of the header, the footer or a layout is written inside `component.edit`; tokens with `token.set`, component looks with `cell.set`; structure with the `tree.*` ops.
- **Undo.** Each write answers its `undo`, the `history.undo` call for that step; an agent takes back only its own token's newest step, and a person takes back anything else in Admin › History.
- **Doors.** Publish, roll back, uploads, fonts, members, form messages, mail, domains and sites are doors, each alone in its batch, with its own confirmation, dry-run and limit; publish and roll back only on the human's go.
- **Design system files.** The `design.import` door takes a Tokens Studio zip or file, a DTCG file or a Figma variables export as base64: a dry run answers the plan (added, changed, kept, skipped, new sets and themes), applied it is one step one undo takes back. `design.export` answers the site's own as the same zip.
- **Upload records.** `media.add`, `media.replaceBlob` and `font.add` are listed `offered: false` with the door that sends them (`media.uploadFile`, `font.uploadFace`), and refused in an agent's batch with words naming it.
- **Contrast.** Judged at WCAG AA: 4.5:1 for text, 3:1 for large text (at least 24 px, or 18.66 px at weight 700 or more), 3:1 for the graphic of a link or button with no text. A write that leaves a pair short is corrected in the same step (the answer's `corrections`) or refused with `contrast.uncorrectable`. Keeping a hard-to-read pair is a person's decision in Editor › Checks.
- **Person-only acts.** The site's email settings, deleting a site, packages, people, tokens, downloading messages and triaging reports are refused with `operation_forbidden`, the place and its link: the skills hand the person that link, and `libretto-admin-browser` opens it for them.
- **Reads and progressive discovery.** 47 resources (including the on-demand `recipes` read holding multi-step editing recipes), the admin's own reads; long lists are cut and named in `bounded` with the URI that reads on. Empty `discover_operations` calls return a compact domain index (`mode: "index"`) to cut first-contact context cost. `reports` holds the issues the agent reported and the owner's answers. A published version's pictures come back as images: `version-screenshots/<version>` lists them by their `version-screenshot` URIs, at most 4 in one answer.
- **OAuth 2.1 and visitor-data opt-in.** Hosted MCP now supports OAuth 2.1 connectors (RFC 9728 / RFC 8414, PKCE S256, DCR and CIMD) for Claude Desktop and claude.ai, and gates all 9 `submission.*` and `member.*` doors behind per-token visitor-data opt-in (`token_visitor_data_denied` by default, toggled in Account › Agents).
- **Places.** `site_context.urls.places` holds a link for every place a refusal or the guide sends a person to.
- **Screenshots.** `render_preview` shows the draft or the live page at a device or a width, in a language, under a theme, as a guest, a member or a role, one item of a collection, the first or the last frame of motion, scrolled; `compare_reference` takes the same view against an image or a public page.

### Files

- `libretto-files` uploads through the `media.uploadFile` and `font.uploadFace` doors, the file as base64 in `data`, at most 20 MB a call, every kind of media and WOFF2, WOFF, TTF and OTF fonts. A ZIP or a larger file is refused with "upload it in Admin › Media". A folder goes 50 files a call; what the library holds is skipped, read through the `media` resource; the space left through `media-space`.
- `import_design_file` sends a design system file (.zip or .json, at most 20 MB) from its path to the `design.import` door: a dry run first, which answers the plan; then, unless only the dry run is asked or the file changes nothing, the import as one step. The file never travels through the conversation.
- It refuses a site on the old engine and a token of several sites without `siteId`.

### Reference

- `reference/operations/` is generated from `data/agent-registry.json`, the registry Libretto writes for agents (`scripts/reference-from-registry.mjs`): 160 ops and 34 doors in 14 domains, the 10 acts only a person does, the 8 tools, the 47 resources and the 32 places of `site_context.urls.places`, with the server's guide.
- The recipes are rewritten for core. New: blogs and articles, members and private pages. Gone: brand canvases (no core door renders or prints a canvas) and blogs and templates.
- `scripts/check-names.mjs` fails on any op, door, resource, tool, code or `urls.places` key the skills, recipes, server or README name that the registry lacks. The codes are the registry's own list (`codes`: every refusal, said and finding code an agent can meet, with its words), not a list kept here.

## 0.5.9

### Motion

- The motion recipe opens its hand-built part with the common requests (intro or page-load sequence, a header that differs per page, a title that zooms on scroll, a logo docking into the bar) and how to build each, so a missing recipe is not reported as a missing capability.

## 0.5.8

### Files

- A PDF has its own ceiling, 20 MB, as Libretto's: a larger one is told to compress (export again with pictures at 300 ppi, or a smaller-file preset) and stays a PDF; nothing tells anyone to turn a PDF into a picture. Images and SVGs stay at 5 MB; videos go up to 20 MB through Claude, larger ones through the admin's Media.

### Collections

- A repeater points at another collection with the tree op `set_source` (its whole source: collection, filter, sort, limit); `set_props` on a repeater is refused, so the collections recipe no longer suggests it.
- A component field's name is keyed by the site's own language codes (`{ "it": "Titolo", "en": "Title" }` on an it, en site); another key is refused.

## 0.5.7

### Motion

- Claude can write motion the recipes do not cover yet: a scene that repeats (a logo that swings forever), a bar that rides away scrolling down and comes back scrolling up, a full-screen menu that holds the page still, a heading that enters line by line or word by word, sections that stack as you scroll, a logo visitors can drag, a node shown on some sections only, and header motion that plays on every page. For each one the guide says the limits and what a visitor with reduced motion sees.
- A screenshot says what a visitor with reduced motion sees, so Claude knows when a capture shows a scene's end and when its start.

### Header and fonts

- A fixed bar keeps clear of a phone's home indicator and notch (safe areas).
- Text styles can be italic or slanted, drawn by the family's italic or by a variable font's slant axis; Google Fonts families bring every alphabet Google serves; a variable font file is one upload for its whole weight range.

## 0.5.6

### Brand

- Claude can light a dot grid from a picture in one step, the way the editor's "Light the dots from a picture" does: the dots around the figures of the photo, with the size of the area and how much of it must hold drawing as settings. The guide says what it can and cannot tell apart (a figure from a line of the plan) and how to fix the rest.

## 0.5.5

### Brand

- Blends and transparency print the way a print designer flattens them: a grid of dots in multiply over a photo, a picture with transparent pixels or a faded layer is flattened with what lies under it into a 300 ppi CMYK area, over a flat colour it stays vector in the computed colour, and everything above stays sharp. Claude tells you what was flattened.
- Claude sees the print file before it goes to the printer: the page of the PDF, bleed and crop marks included.
- A canvas can let the studio change a layer's blend and opacity.

## 0.5.4

### Brand

- Claude now sees the canvas it draws. A draft render (and a render of an approved canvas) arrives as a picture it can look at, not as a block of text, so it can judge the layout before it approves or prints.
- Claude can compare a canvas with the reference you give it (a file in the media library, an image link or a web page): it gets the reference, its render and the places they differ side by side, and fixes the biggest differences first.
- Claude can make a dot grid follow a picture (so the dots stay on the photo when it moves or is cropped for another format), and the guide explains how, with an example.
- Printing a canvas asks only for the media library's revision, as the guide always said.

## 0.5.3

### Brand

- A new guide for posters, flyers and social graphics: formats in millimetres or pixels, bleed, margins and safe zones, the print colours, the fonts a print file needs, and how to read what the print refuses.
- Claude can light chosen dots of a dot-grid layer from their positions (single dots or whole rows) instead of failing to write the pattern; the change is one step and can be undone.

### Fonts

- Font files can be TTF, OTF or WOFF as well as WOFF2: Libretto converts them to WOFF2 when it stores them, so Claude no longer asks you to convert a file first.
- A Google font imported without a `display` setting now uses `swap` (the text shows at once and changes when the font has loaded).

## 0.5.2

### Brand

- Claude can finish a brand canvas on its own: it looks at the canvas as it stands, approves it when you say so, and makes the print PDF (PDF/X-3, FOGRA39, with bleed and crop marks), which lands in the media library. If the canvas holds something a print file cannot (a colour without its CMYK, a shadow, a transparency), it tells you what and where.

## 0.5.1

### Brand

- The brand rules you put into Libretto reach Claude: before it writes copy, composes a brand canvas or picks colours, it reads the site's brand brief (the concept, the tone words, the do and don't rules, the logos, and the brand colours and fonts as the design system draws them) and follows it.

## 0.5.0

Everything new since 0.4.7.

### Pictures, drawings and fonts

- Icons, illustrations and charts drawn in the site's own colours: upload an SVG with `upload_media_file` (naming its text and accent colours when the file paints them), place it on an SVG drawing, and colour and size it with the design system's tokens.
- A picture with words in it (a chart, a poster, a drawing) can differ by language, and so can a page's or an article's share image and a node's ARIA label.
- Variable fonts upload at their weight range, so a text style can use any weight inside it; a variable face stored at one weight by an earlier version can be uploaded again to fix it.

### Pages, texts and articles

- Footnotes in a rich text: a raised number that links to its note, and a `↩` back-link that a screen reader announces in words.
- A page for addresses that do not exist (your own 404 page), per language if needed.
- Folders: pages under an address segment that has no page of its own (`/note/tema/libretto`).
- An article keeps its real date (a note written in March), on a draft or an already published article.
- Text styles that set how lines break (balanced headings, tidy paragraphs) across the whole site.
- Contact forms: their error messages per language, the error summary, the required marks, a consent sentence with the privacy link inside, and where the send button sits.
- The site's own email: send form notifications through the site's SMTP server, send a test email, and find the messages that were not emailed.

### Motion

- Scenes that draw a line, count up to a figure or decode a text, and two ready patterns: bars that grow in turn and a ratchet that turns one tooth per value.
- Scenes on the named parts of a drawing (a wheel, a chart's bars, an illustration drawn layer by layer) and on a stat's value.

### Checking and publishing

- Screenshots and reference comparisons show every animation at its end state, as the reference page is captured; ask for the first frame to see where a scene starts.
- Comparisons against a live reference page and one of its sections, without taking screenshots by hand.
- A busy screenshot queue is waited out instead of failing: Claude waits for its turn (a call may take a few minutes) and tries again once when the server asks it to.
- Before a publish, Claude names the pages that stay offline because a page above them is still a draft, and the menu links that lead to them.

---

*Legacy engine note: sites on the pre-core Libretto engine stay on the archived `0.5.x` plugin line (`0.5.0`–`0.5.9` above). Never install `0.5.x` and `1.x` side by side for the same site.*
