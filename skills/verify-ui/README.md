# verify-ui
**EN:** Claude Code skill that makes Claude look at the rendered page before saying UI work is done: headless screenshots, console errors, accessibility check, and pixel or style diff against a reference.
**TH:** สกิลให้ Claude Code เปิดดูหน้าจริงก่อนบอกว่างาน UI เสร็จ: แคปหน้าจอแบบไม่เปิดหน้าต่าง ดู error ตรวจ accessibility และเทียบกับภาพหรือหน้าต้นแบบ

ต้องมี / Needs: Node.js, Python 3 (numpy, Pillow), [playwright-cli](https://github.com/microsoft/playwright-cli)

ติดตั้ง / Install:

```bash
cp -r skills/verify-ui ~/.claude/skills/
npm install -g @playwright/cli@latest
playwright-cli install-browser chromium
cd ~/.claude/skills/verify-ui && npm install playwright-core axe-core && npx playwright-core install chromium
pip install numpy pillow
```

ใช้ครั้งแรก / First use: บอก Claude ว่า "เช็ค UI หน้านี้" · ask Claude to "check this page", or:

```bash
node ~/.claude/skills/verify-ui/scripts/axe-check.mjs http://127.0.0.1:8000/page.html
python ~/.claude/skills/verify-ui/scripts/ref-diff.py --selftest
```

License: MIT. axe-core (MPL-2.0) and Playwright (Apache 2.0) are installed from npm, not copied here.
