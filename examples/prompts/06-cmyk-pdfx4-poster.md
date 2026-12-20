# 06 — CMYK PDF/X-4 Poster Canvas

**Goal:** Author a print-ready A3 poster reusing web design tokens and verify ISO 15930-7 PDF/X-4 rules.

## Prompt

```text
Create an A3 portrait Print Studio canvas reusing our site's headline font and primary ink token for '<EVENT TITLE>'. Queue an output.render PDF/X-4 proof and verify all 14 checkPdfx rules.
```

## Expected Tool Chain

1. `site_context`
2. `discover_operations` (`query: "canvas"` / `names: ["format.create", "outputProfile.create", "surface.set", "output.check", "output.render"]`)
3. `read_resources` (`tokens`, `design`)
4. `dry_run_ops` → `apply_ops` to create the A3 format, bind tokens, and lay out content
5. `output.check` and `output.render` (alone in its batch) to generate and verify the CMYK PDF/X-4 proof

## Safety Check

- Reuses the site's typography and brand ink tokens instead of drifting into unapproved colors.
- Reports any DeviceRGB, unembedded font, TrimBox/BleedBox, or OutputIntent preflight finding explicitly.
