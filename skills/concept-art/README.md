# concept-art
**EN:** Claude Code skill that turns a request into one board of numbered design options: it writes tested image prompts, refuses wording and look-alike designs that are known to fail, and lays the pictures (or HTML UI mock-ups on real screenshots) out as one image to choose from.
**TH:** สกิลทำ "บอร์ดแบบให้เลือก" ให้ Claude Code: เขียน prompt ภาพที่ลองแล้วว่าได้ผล กันคำและแบบที่ออกมาซ้ำหรือดูเก่า แล้วจัดภาพ (หรือ UI แบบ HTML บนภาพเกมจริง) เป็นภาพเดียวมีเลขให้เลือก

ต้องมี / Needs: Node.js 22.18+ หรือ 24.2+, Playwright, และโปรแกรมเจนภาพที่คุณมีสิทธิ์ใช้เอง (สกิลนี้ไม่เจนภาพให้) · your own image model: the skill writes the prompts, it does not paint.

ติดตั้ง / Install:

```bash
cp -r skills/concept-art ~/.claude/skills/
cd ~/.claude/skills/concept-art/kit && npm install playwright-core && npx playwright-core install chromium
```

ใช้ครั้งแรก / First use:

```bash
mkdir my-board && cp ~/.claude/skills/concept-art/kit/example-map.json my-board/spec.json
node ~/.claude/skills/concept-art/kit/prompts.mjs my-board/spec.json     # -> my-board/prompts/*.txt
# paint each prompt, save as 1.png, 1-second.png, ... in my-board
node ~/.claude/skills/concept-art/kit/board.mjs my-board/spec.json       # -> my-board/board.jpg
```

ฟอนต์ใช้ของเครื่องคุณ และไม่มีภาพเกมแนบมา ใช้ภาพที่คุณมีสิทธิ์เอง · System fonts are used and no game pictures are included.
License: MIT.
