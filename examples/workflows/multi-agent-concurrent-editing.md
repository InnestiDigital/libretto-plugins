# Multi-Agent Concurrent Editing (`baseRevisions`)

Libretto uses per-leaf optimistic concurrency (`baseRevisions`), so multiple specialized agents can work on the **same site in parallel** without silently overwriting each other's changes or touching production.

## Roles & Token Scopes

| Agent | Role / Token | Owned Leaf Scope | Forbidden Actions |
| :--- | :--- | :--- | :--- |
| **Designer** | Administrator or Designer token (`allowVisitorData: false`) | Design tokens, component styles, Print Studio canvases | Publishing live, editing secondary-locale copy |
| **Translator** | Content author or Designer token (`allowVisitorData: false`) | Secondary-locale translations (`translations/it`, localized slugs) | Design tokens, publishing live |
| **QA / A11y** | Read-only review workflow | `render_preview { mode: "audit" }`, `compare_reference`, `read_resources` | All writes (`apply_ops`) |

Create separate scoped tokens in **Account › Agents** so each agent has its own History attribution, independent revocation, and isolated `undo` trail.

## Concurrent Execution Pattern

```text
1. Designer reads `site_context` + `tokens` -> gets `baseRevisions` for `design/*`
2. Translator reads `site_context` + `texts/<pageId>?lang=it` -> gets `baseRevisions` for `i18n/it/*`
3. Designer sends `dry_run_ops` -> `apply_ops` touching only `design/*` leaves
4. Translator sends `dry_run_ops` -> `apply_ops` touching only `i18n/it/*` leaves
   -> Both succeed concurrently because leaf paths do not overlap.
5. QA runs `render_preview { mode: "audit" }` at 1440px and 390px + `compare_reference`
6. Human reviews steps in History and clicks Publish (or explicitly instructs one agent to publish).
```

## Collision Recovery (`stale_revision`)

If two agents ever modify the same leaf path concurrently (for example, both update the same page heading):

1. The first batch commits and increments that leaf's revision.
2. The second batch is rejected **atomically** with `stale_revision` and the conflicting `paths` — nothing is partially written or silently clobbered.
3. The second agent must:
   - call `site_context` with `{ "only": "baseRevisions" }`,
   - re-read the affected leaf via `read_resources`,
   - re-evaluate its diff against the fresh state,
   - send a new `dry_run_ops` → `apply_ops` batch with a fresh UUID `requestId`.

## Rules for Multi-Agent Prompts

- Never share a single `requestId` across two distinct edits (a repeated `requestId` is treated as an idempotent retry of the first batch).
- Pass only the latest `revisions` returned by each successful write over your cached `baseRevisions` map.
- Keep `history.undo` aware of ordering: an agent can undo only its own newest step; if another agent saved afterwards, apply the returned `revert` batch instead (or ask a person to roll back in **History**).
- Never let any agent pass `confirmed: ["publish"]` or `confirmed: ["destructive"]` automatically — human sign-off closes the loop.
