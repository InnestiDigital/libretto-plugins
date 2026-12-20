# 05 — Accessibility & Contrast Audit

**Goal:** Audit published routes on desktop and mobile and prioritize concrete fixes.

## Prompt

```text
Run render_preview audit mode on all published web routes at 1440px and 390px. Rank contrast.fails, missing alt text, and heading hierarchy issues by severity with proposed batch fixes. Do not apply changes yet.
```

## Expected Tool Chain

1. `site_context`
2. `read_resources` (`pages`)
3. `render_preview` (`mode: "audit"`) for each published page at desktop and mobile widths
4. Optional `read_resources` (`contrast/<pageId>`, `findings/<pageId>`)

## Safety Check

- Read-only pass; zero mutations sent.
- Reports actual ratios and axe-core findings returned by Libretto.
- Never proposes lowering or bypassing WCAG thresholds silently.
