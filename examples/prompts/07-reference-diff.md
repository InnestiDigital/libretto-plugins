# 07 — Reference Pixel-Diff Check

**Goal:** Compare a draft page against a target HTTPS page or uploaded media image and rank visual deltas.

## Prompt

```text
Compare our draft homepage against <HTTPS_URL_OR_MEDIA_ID> using compare_reference. Summarize spacing, hierarchy, and typography deltas in a prioritized checklist. Do not edit yet.
```

## Expected Tool Chain

1. `site_context`
2. `compare_reference` with `pageId` and reference image media ID or public HTTPS URL (desktop `1440px` and mobile `390px`)

## Safety Check

- Read-only comparison; no mutations sent.
- Distinguishes structural layout deltas from font-weight, color, and spacing deltas, proposing token-backed fixes rather than raw CSS overrides.
