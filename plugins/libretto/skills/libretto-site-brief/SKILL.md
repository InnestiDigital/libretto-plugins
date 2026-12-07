---
name: libretto-site-brief
description: Start a new Libretto site by asking the person for the site brief (purpose, audience, tone, look, reference, logo) through choices, before building any page. Use when the user asks to build, make or create a website, a new site, un sito nuovo, or when Libretto refuses with brief.incomplete.
---

# The site brief

A good site comes from a few decisions made before anything is built: what it is for, who it speaks to, how it sounds and how it looks. A new Libretto site can hold those answers as its **brief**. While the brief misses an answer, Libretto refuses an agent's other writes with `brief.incomplete`; the person is never blocked and can answer in Admin › Settings › Brief.

## When

- `site.create` answered `brief: "needed"`, or `site_context.brief.state` is `"needed"`.
- A write was refused with `brief.incomplete`: its `brief.next` names the next answer, `read` names the `brief` read.
- The person asks for a new site, even before one exists: create it, then start here.

`site_context.brief` absent: the site holds no brief (an existing site, a copy, an import). Do not ask for one; work as usual.

## 1. Read the brief

`read_resources` `libretto://site/<siteId>/brief` (unlisted: it is not in `resources`, read it by name). It answers:

| Field | What it holds |
|---|---|
| `answers` | What is set: `purpose`, `audience { pick, line? }`, `tone [ids]`, `look`, `reference { url } \| { none }`, `logo { mediaId } \| { none }` |
| `missing`, `next` | The rules still open (`brief.purpose`, `brief.audience`, `brief.tone`, `brief.look`, `brief.reference`, `brief.logo`) and the one to ask next |
| `retired` | Answers whose id left the catalogue: ask those again |
| `catalogue` | `audiences`, `tones`, `looks` (each with `label.en`/`label.it`, a look with `palette`, `fonts` and `previewUrl`) |
| `apply` | Once complete: `fonts` to add and `ops` that give the site its look |

## 2. Ask, one answer at a time

Ask in the person's language, with the catalogue's labels, never the ids. Offer choices; the person may answer in their own words, and you map them to the closest choice and say which.

1. **Purpose**: what the site is for, one or two sentences. Their words, lightly tidied.
2. **Audience**: one choice from `catalogue.audiences`, plus an optional line in their words ("famiglie del quartiere").
3. **Tone**: two or three choices from `catalogue.tones`. One, or four, is not accepted: ask again.
4. **Look**: list the looks with each `previewUrl` (under the site's platform address) and ask them to open the examples before choosing. Name the fonts each look uses.
5. **Reference**: a site they like (an https address), or none.
6. **Logo**: a picture they have (upload it with `upload_media_file`, then use its media id), or none yet.

Never pick for the person without saying so. If they say "you choose", propose one choice with a reason and wait for a yes.

## 3. Record the answers

Each answer can go as soon as it is given, or all together; one batch each way:

- Purpose: `settings.setGeneral` `{ "general": { "siteDescription": "<their words>" } }`.
- The rest: `guideline.setBrief` with only the answers you have, for example `{ "audience": { "pick": "local-customers", "line": "Famiglie del quartiere" }, "tone": ["warm", "friendly"], "look": "warm-earthy", "reference": { "none": true }, "logo": { "mediaId": "<id>" } }`. `null` clears an answer. An id outside the catalogue is refused with `invalid_input`.

These ops, and logo uploads, are accepted while the brief is incomplete. Read `brief` again after writing: `missing` should shrink.

## 4. Give the site its look

When `missing` is empty, `brief.apply` holds the look:

1. Each of `apply.fonts` with the `font.addGoogle` door `{ "family", "weights" }`, alone in its batch, one call each.
2. `apply.ops` as **one** batch (`message` "Applicato lo stile scelto nel brief" or the like): the palette, the heading and body families, the text styles moved to the body family and the accent roles.
3. Look at it (`render_preview`, desktop and mobile) and show the person.

Then build, in their words, from the brief: the purpose in the hero, the audience in what each section says, the tone in the wording. The [site brief recipe](../../reference/recipes/site-brief.md) has the whole walk; later changes to the look follow the [design update](../../reference/recipes/design-update.md).

## A refusal you did not expect

`brief.incomplete` without a `call` means your token may not ask for design changes: give the person the refusal's link (`urls.places["settings.brief"]`, Admin › Settings › Brief) and ask them to answer there. Never retry the same batch hoping it lands.
