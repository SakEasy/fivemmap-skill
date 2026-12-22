# ui-craft
**EN:** Claude Code skill that keeps a UI from looking AI-generated: eight hard bans, how to pick the surface type, and two scripts that measure a rendered page (contrast, hit areas, accent use, tables, clutter).
**TH:** สกิลกันหน้าจอ UI ดูเป็นงาน AI ให้ Claude Code: ข้อห้าม 8 ข้อ วิธีเลือกรูปแบบหน้า และสคริปต์ 2 ตัวที่วัดจากหน้าจริง (คอนทราสต์ ขนาดปุ่ม สีเน้น ตาราง ความรก)

ต้องมี / Needs: Node.js, [playwright-cli](https://github.com/microsoft/playwright-cli)

ติดตั้ง / Install:

```bash
cp -r skills/ui-craft ~/.claude/skills/
npm install -g @playwright/cli@latest
playwright-cli install-browser chromium
```

ใช้ครั้งแรก / First use: บอก Claude ว่า "ใช้ ui-craft ตรวจหน้านี้" · ask Claude to "check this page with ui-craft", or run by hand:

```bash
playwright-cli open http://127.0.0.1:8000/page.html
playwright-cli eval "$(cat ~/.claude/skills/ui-craft/scripts/craft-check.js)"
playwright-cli eval "$(cat ~/.claude/skills/ui-craft/scripts/density-check.js)"
```

รายการว่างแปลว่าสคริปต์ไม่เจอปัญหา ยังไม่ได้แปลว่าหน้าจอดี · An empty list means nothing was found, not that the screen is good.
License: MIT. The bans are adapted from unslop (CC BY 4.0) and impeccable (Apache 2.0), credited in `SKILL.md`.
