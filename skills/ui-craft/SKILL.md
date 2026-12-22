---
name: ui-craft
description: 'Stop a screen from looking AI-generated, and check it with numbers before showing it. Use before writing HTML/CSS or rendering a preview, and whenever designing, restyling or fixing a UI: a web page, a dashboard, a game HUD or menu (for example a FiveM NUI), a card, a poster or a sheet of rendered 3D items.'
---

# UI craft: no AI slop, and a measurable floor

## Why pages look AI-generated even when the HTML is clean

- **Developer wireframe with a costume:** `<div>` boxes with 1 px borders, one-sided accent strips, ALL-CAPS eyebrows, `A · B` strings and tinted gradient headers on top of large empty dark rectangles. It reads as a SaaS admin dashboard, whatever the product is.
- **CSS geometry instead of real art:** rotated squares as emblems, wireframe placeholder slides, one icon reused for things it does not show, flat unwrapped UV textures instead of the worn or assembled object.
- **Soft raster art forced to low resolution:** an ~800 px diffusion picture projected onto a 1024 px DXT1 texture gives stair-stepped edges and mushy emblems.

## 1. Eight hard bans

Adapted from [`unslop`](https://github.com/heydamir/unslop) (Damir Sokolovsky, CC BY 4.0) and the craft floor of [`impeccable`](https://github.com/pbakaus/impeccable) (Paul Bakaus, Apache 2.0).

1. **No one-sided accent bars.** No `border-left: 3px solid` or `border-top: 2px solid` strips on cards, banners or rows. Use surface contrast, a full hairline or a leading emblem.
2. **No ALL-CAPS eyebrow labels above headings.** The heading or the number carries its own hierarchy.
3. **No equal-size stat-card grids.** Do not chop a screen into 3 to 5 identical boxes of label plus value. Lead with one focal element and put the secondary numbers in a quiet compact strip (`font-variant-numeric: tabular-nums`).
4. **No CSS shapes, Unicode glyphs or emoji standing in for art or icons.** Use the real logo, real item cutouts, real portraits and one consistent line-icon set.
5. **No coloured gradient washes or neon glows on chrome.** Keep chrome quiet (neutral steps) and spend the accent colour once, on the primary action or the active state.
6. **No more than 25 % dead space inside a container.** Hug the content on a 4 px spacing scale, or remove the outer box.
7. **No fake background in a mock-up.** A UI that sits over something (a game, a photo, a video) is rendered over a real frame of it, never over a CSS gradient.
8. **No unwrapped textures or low-resolution projections** when grading 3D items: show clothes worn on a model and props assembled, with clean hard-surface UVs and vector masks for logos (2048 px for close-up hero objects).

## 1b. Job first

Before choosing a layout, write one sentence in your notes (not on the screen): "When <situation>, <who> wants to <motivation> so that <outcome>". The most prominent element and the single primary action must answer that job. What does not serve it is demoted or cut.

## 2. Pick the surface type first

Before touching code, get real references (3 to 5 shipped products of the same kind, or a frame the requester gave you) and pick the type:

- **A. Cinematic or broadcast overlay** (cutscenes, banners, result screens, kill feeds): no modal or dashboard boxes. Keep 75 % or more of the frame open, with a soft edge vignette only. Large display type (72 to 140 px numerals and verdicts) anchored to one corner or the lower third, with real emblems and characters.
- **B. Dense panel** (inventory, crafting, shop, settings): 4 px rhythm, fixed row heights, quiet surfaces, 1 px low-alpha dividers. Item art and numerals are the brightest things; buttons and chrome recede until hovered.
- **C. Poster or announcement:** not a flat canvas slide. Compose over real photography or renders with depth and light, with the logo part of the artwork.
- **D. Sheets of 3D props, maps or animations:** render the real asset (Blender), see rule 8.

## 3. A second pair of eyes before anyone else sees it

Grading your own screenshot misses your own habits. Render real PNG screenshots, then give them to a second reviewer that can open images (another model or a fresh session with no history) with this instruction:

> Open every PNG in this folder. Grade strictly as an anti-AI-slop art director: (1) the eight hard bans (one-sided bars, ALL-CAPS eyebrows, equal stat boxes, CSS fake icons, gradient washes or glows, more than 25 % dead space, fake gradient background, blurry textures), (2) the right logo, (3) 3 to 4 genuinely different layouts shown beside a real reference. Answer PASS or FAIL with exact element redlines.

Fix every redline and render again before showing it.

## 4. Measurable craft floor (R1 to R9)

The bans say what a screen must not contain. These say what a finished screen measurably has. Gathered from the @ux_snacks UX series and published UX laws, reworded; rules that repeated a ban or pulled game screens toward SaaS cards were dropped.

| # | Rule | Checked by |
|---|---|---|
| R1 | One accent-filled action per modal, form, toolbar or action row (tabs, chips and destructive actions excluded). In a two-button confirm dialog the result button is filled, the other is text or outline. | script; two equal plain fills are read by eye |
| R2 | Hit area: non-inline controls are at least 44x44 CSS px on a phone-width page, 32x32 on desktop and in-game UI (a compact icon may be 24x24 with an 8 px gap). Pad a small icon, do not draw it bigger. Inline prose links are exempt. | script |
| R3 | Text contrast on the real surface: body 4.5:1; text of 24 px or more (18.67 px bold) 3:1. On a `#1D1B20` panel muted grey must be at least `#838383` (4.50:1); `#767676` fails at 3.76:1. | script (text only) |
| R4 | No `#000000` as text colour or panel fill (40x40 px or larger): use near-black steps. `#FFFFFF` only for the brightest element, not for body text on a dark panel. | script |
| R5 | At most two font families on a screen, one per role. Monospace and icon fonts are not counted. | script |
| R6 | Tables and dense lists: numeric columns right-aligned with `tabular-nums`; the header differs by fill, weight or size; one line per cell with ellipsis; horizontal hairlines only. | script |
| R7 | Every gap and padding is a multiple of 4 px; the gap inside a group is at least 8 px smaller than between groups. Space before a drawn line. | by eye |
| R8 | A loading list or card shows a skeleton shaped like the content, not a bare spinner. A field error says what is wrong and how to fix it, next to the field as icon plus text, and keeps the typed value. Dialog buttons name the result ("Save settings"), never "OK" or "Submit". | by eye, state screenshots |
| R9 | The selected nav item, tab or row differs from the others by two cues or more (fill, weight, border, colour); at most two chromatic hues in a nav bar. A multi-step flow shows its steps. | script; steps by eye |

Run `scripts/craft-check.js` on the loaded page. It measures R1 to R6 and R9 and prints the failing elements as JSON:

```bash
playwright-cli open http://127.0.0.1:8000/page.html
playwright-cli eval "(window.CRAFT_BG='#1D1B20', 0)"   # optional: colour behind background images, else R3 skips that text and counts it
playwright-cli eval "$(cat ~/.claude/skills/ui-craft/scripts/craft-check.js)"
```

`playwright-cli` refuses `file:` URLs and stays on `about:blank`: serve local previews over http (`python -m http.server --bind 127.0.0.1`). A run on a blank page returns all zeros, so check `location.href` or a node count with the result. Set `window.CRAFT_MIN` to override the hit floor. An empty list means "nothing found", not "good".

Not adopted, with the reason: "one typeface per screen" (two roles are common and fine); trend galleries with glows and glassmorphism (ban 5); a big number with a comparison on every result screen (that is the SaaS KPI look, ban 3); "44 px everywhere" (that is the touch target; WCAG 2.2 AA minimum is 24 px).

## 5. Clutter (D1 to D6)

A screen can pass R1 to R9 and every visual review and still be too busy to use. Run `scripts/density-check.js` as well:

```bash
playwright-cli eval "$(cat ~/.claude/skills/ui-craft/scripts/density-check.js)"   # returns JSON {counts, limits, fail, items}
playwright-cli eval "(window.DENSITY_LIMITS={D2:9}, 0)"                           # per-screen override; note why
```

The limits come from 18 reference screens (main menu, store, battle pass, inventory, missions, social, settings and confirm dialogs of three commercial games). They have been checked against only one rejected page: treat a failure as "look again", not as proof.

| # | Rule | Limit | Seen in the references |
|---|---|---|---|
| D1 | Loud-filled actions (saturated fill) in view; with a dialog open, count inside it only | <= 1 | 0 or 1 in all 18 |
| D2 | Tabs or nav items in one row; extra ones go behind "More" or into a second level | <= 7 (settings 9) | 2 to 6, settings 7 to 9 |
| D3 | Chips and badges (short text in its own box); prefer coloured text or a dot plus a word | <= 6 | chips sit on item tiles, not on every row |
| D4 | Surfaces nested three deep (panel, card, box) | 0 | references group by spacing |
| D5 | Distinct font sizes (for example 14, 16, 20, 30; display numerals extra) | <= 6 | not counted |
| D6 | Muted grey sub-lines longer than three characters; cut the ones that restate the obvious or show them on hover or focus | <= 12 | not counted |

Fix in this order:
1. Write the job sentence (1b). The element that answers it is the only one that is large and lit.
2. Fill exactly one action with the accent; every other action is ghost or text, a destructive one is red text.
3. Delete before restyling: helper sentences, a count above its own list, a tag repeated on every row.
4. Keep the 5 or 6 most used tabs, put the rest behind "More".
5. Only then fix the type scale and spacing.

One trial on a cluttered page, changing only what was shown:

| | Tabs | Chips | Font sizes | Sub-lines | Words |
|---|---|---|---|---|---|
| Before | 11 | 16 | 10 | 25 | 236 |
| After | 6 | 5 | 5 | 9 | 160 |

## Motion and type

From published design systems (Material 3, Apple HIG), not from an A/B test:
- Small controls (tab, toggle, row highlight) move in about 150 to 200 ms; panels and pages 250 to 400 ms; full-screen changes at most 500 ms.
- Entering elements decelerate, `cubic-bezier(0.05,0.7,0.1,1)`; leaving ones accelerate, `cubic-bezier(0.3,0,0.8,0.15)`.
- Never block input during an animation; nothing loops while idle; animate only `transform` and `opacity` (matters for CPU cost in embedded UIs).
- One type scale of at most six sizes; emphasise with one weight step rather than a new size; no Light or Thin weights.
- Thai text needs about 7 % more line height than Latin.
- Web: nested rounded corners use inner radius = max(0, outer radius - border width - padding). Wrap animation in `prefers-reduced-motion`.
