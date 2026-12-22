---
name: verify-ui
description: 'Look at the real rendered page before calling UI work done: headless Playwright CLI screenshots read as images, console and network errors, accessibility check, and pixel or style comparison with a reference. Use after changing HTML, CSS or a component, when a page looks wrong, when copying a given design, and when preparing design options for someone to choose from. Not for backend-only changes.'
---

# Verify UI by looking at it

A build that passes says nothing about how a page looks. The work is done when you have seen the page, with real data, at the sizes people use.

`<skill>` below is the folder of this skill (usually `~/.claude/skills/verify-ui`).

## Steps

1. Serve the page over HTTP (`file://` is blocked by `playwright-cli`). Prefer the project's dev server with real data. For static files:
   `python -I -m http.server <port> --bind 127.0.0.1 --directory <dir>` as a background command. Note its PID.
2. `playwright-cli open http://127.0.0.1:<port>/<page>` (headless, no window).
3. `playwright-cli screenshot --filename=<scratch>/desktop.png`, then `playwright-cli resize 390 844` and `playwright-cli screenshot --filename=<scratch>/mobile.png`.
4. Read both PNG files and check them: clipped or overlapping text, invisible or low-contrast controls, rendering of non-Latin scripts, empty areas, alignment.
5. Accessibility, deterministic: `node <skill>/scripts/axe-check.mjs <url>` (missing names, labels, alt text, lang, contrast). Exit 2 means violations; fix the serious and critical ones. In a test with 7 seeded defects it found all 7 with no false alarm, about 0.3 s a page.
6. `playwright-cli console error` and `playwright-cli requests`: report script errors and failed requests.
7. Fix, `playwright-cli reload`, screenshot again, compare before and after.
8. `playwright-cli close`, then stop the server by its PID (never kill `node` or `python` by name).
9. Report what you saw, with the screenshot paths.

Empty-state renders, jsdom, test counts and log lines are not evidence that a page looks right.

## Copying a given picture

First pick the font by eye: two or three candidates enlarged beside the reference letters. Then in every pass set the viewport to the size of the reference, switch animations off, wait for `document.fonts.ready`, and run

```bash
python "<skill>/scripts/ref-diff.py" ref.png out.png --box <x,y,w,h of the piece> --skip <logo or photo> --png diff.png
```

(`--blur 0` for a sharp screenshot). Open `diff.png` and fix the worst cells first; the script prints both colours of each cell. The number shows where to look. It does not judge letter shapes and is no pass mark, so never distort the design to lower it.

## Matching an existing page

When the original exists as HTML (a port, restyle or refactor that must look the same):

```bash
node "<skill>/scripts/dom-diff.mjs" original.html yours.html [WIDTHxHEIGHT]
```

It lists the differing computed styles and boxes. In one trial with seeded defects this led to 20 of 20 fixed, against 14 of 20 from screenshots plus a pixel diff. It cannot help when you only have a picture.

## Before a design goes to whoever approves it

Answer each item yes, no or skip, and send the answers with the pictures.

1. **Reference first.** Get the given frame or 3 to 5 real shipped graphics of the same kind and show them beside the options. Layouts invented with no reference are rejected far more often than close copies of one.
2. **3 or 4 clearly different layouts**, finished and side by side. Variants of one layout do not count, and neither does one design shown alone. A pass/fail job (a font, a fix) shows before and after instead.
3. **Real assets only:** the real logo, real item cutouts and portraits, never CSS shapes or a placeholder icon with the wrong words on it. Clothes are rendered worn, props with clean UVs.
4. **A real background:** a UI that sits over a game, photo or video is rendered over a real frame of it, not over a CSS gradient.
5. **Nothing pasted on:** no decorative lines or one-sided bars, no ALL-CAPS eyebrows, no rows of equal stat boxes, no gradient washes or glows, no large empty containers, no `A · B` template strings, no leftover colour from an old theme.
6. **Motion** (skip for stills): ease-out on entrances, menus 150 to 250 ms that grow from their trigger, scale 0.97 on press, exits shorter than entrances, no bounce.
7. **Family resemblance is a check, not the design:** applying the product's colours and shapes on top of a dashboard layout does not make it belong.
8. **A second reviewer** that can open images looks at the renders as a strict art director; fix every failure first.
9. **Generated props, icons and animations:** start from one good source picture and show it; compare an animation's limb proportions and bone angles with the reference frames by numbers before posting it.

Record every verdict with the approver's own words. Those words are the next round's rules.

## Notes

- Use Playwright's own headless Chromium (`playwright-cli install-browser chromium`). On one Windows 11 machine every headless start of the installed Chrome or Edge logged a failed Windows logon, and ten of them locked the account.
- Do not drive the user's own visible browser and logins for verification unless they ask.
- More commands: `playwright-cli --help`.
