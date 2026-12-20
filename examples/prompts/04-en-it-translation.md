# 04 — Bilingual EN → IT Translation

**Goal:** Audit and translate missing or stale Italian pages while checking mobile line wrapping.

## Prompt

```text
Audit untranslated or stale Italian pages and slugs. Translate the homepage and pricing page into natural studio Italian, preserve tone and links, run render_preview at 390px mobile to check wrapping, and report any overflows. Do not publish.
```

## Expected Tool Chain

1. `site_context` (confirm `locales` contains `en` / `en-US` and `it` / `it-IT`)
2. `read_resources` (`texts/<pageId>?lang=en`, `texts/<pageId>?lang=it`)
3. `discover_operations` (`names: ["translation.set"]`)
4. `dry_run_ops` → `apply_ops` (one batch per page with Italian History `message`)
5. `render_preview` (`locale: "it"`, mobile `390px` viewport)

## Safety Check

- Preserves links, inline marks, and component props.
- Keeps the edit in draft and flags any truncated button or navbar labels on mobile.
