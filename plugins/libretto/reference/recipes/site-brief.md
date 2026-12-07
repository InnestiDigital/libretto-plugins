# A new site, from its brief

Use when the person asks for a new site, or when a write on a new site is refused with `brief.incomplete`. The skill: `libretto-site-brief`. The look afterwards: [design update](design-update.md).

Ops: `site.create`, `settings.setGeneral`, `guideline.setBrief`, `font.addGoogle`, `token.set`.

## 0. Create the site

`site.create` (a door, alone): its answer carries `brief: "needed"` and `next` when the workspace holds new sites to a brief. The site starts unpublished. Without `brief` in the answer, skip to building.

## 1. Read

1. `site_context`: `brief` is `{ state: "needed", missing, next, read: "brief" }`.
2. `read_resources` `libretto://site/<siteId>/brief`: `answers`, `missing`, `next`, `retired`, `catalogue`.

## 2. Ask, then record

| Rule | Ask | Record |
|---|---|---|
| `brief.purpose` | What the site is for | `settings.setGeneral` `{ "general": { "siteDescription": "..." } }` |
| `brief.audience` | Who it is for: one of `catalogue.audiences`, plus a line in their words | `guideline.setBrief` `{ "audience": { "pick": "<id>", "line": "..." } }` |
| `brief.tone` | Two or three of `catalogue.tones` | `guideline.setBrief` `{ "tone": ["<id>", "<id>"] }` |
| `brief.look` | One of `catalogue.looks`, after opening each `previewUrl` | `guideline.setBrief` `{ "look": "<id>" }` |
| `brief.reference` | A site they like, or none | `guideline.setBrief` `{ "reference": { "url": "https://..." } }` or `{ "reference": { "none": true } }` |
| `brief.logo` | Their logo, or none yet | `upload_media_file`, then `guideline.setBrief` `{ "logo": { "mediaId": "<id>" } }`, or `{ "logo": { "none": true } }` |

One question at a time, the catalogue's labels in the person's language. Several answers may share one `guideline.setBrief`. Read `brief` after each write until `missing` is empty.

## 3. The look

1. `brief.apply.fonts`: one `font.addGoogle` door per family.
2. `brief.apply.ops`: one batch. Dry-run it first and read its contrast findings.
3. `render_preview` the home page, desktop and mobile; show the person.

## 4. Build from the brief

Pages, sections and words follow the answers: the purpose leads the home page, the audience decides what each section says first, the tone sets the wording, the reference is a direction, not a copy. Publish only on the person's go (`libretto-publish`).
