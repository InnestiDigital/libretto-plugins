# 02 — Copy Update & Undoable Batch

**Goal:** Edit a homepage headline in draft as one named, undoable History step and visually inspect the result.

## Prompt

```text
In draft on the homepage, update the hero headline to '<NEW HEADLINE>'. Run dry_run_ops first, apply it as one named History step, and show me desktop + mobile render_preview. Do not publish.
```

## Expected Tool Chain

1. `site_context` (grab `baseRevisions` and homepage `pageId`)
2. `read_resources` (`page/<pageId>`, `texts/<pageId>`)
3. `discover_operations` (`names: ["tree.set_text"]`)
4. `dry_run_ops` with current `baseRevisions`, fresh UUID `requestId`, and human-readable `message`
5. `apply_ops` (identical batch)
6. `render_preview` at `1440px` desktop and `390px` mobile

## Safety Check

- `confirmed: ["publish"]` is omitted; the live site remains untouched.
- Response keeps `entryId` and the `undo` call for single-step rollback.
