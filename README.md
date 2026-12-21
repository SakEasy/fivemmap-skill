# fivem-claude-skills

Claude Code skills and tools for FiveM / GTA V map and prop making, shared by the EasyDev Community.
สกิล Claude Code และเครื่องมือสำหรับทำแมพและพร็อพ FiveM / GTA V แจกฟรีโดยชุมชน EasyDev

## Skills / สกิล

| โฟลเดอร์ | ทำอะไร | What it does |
|---|---|---|
| [`skills/map-pipeline`](skills/map-pipeline) | วางของลงแมพ (.ymap) สร้างพื้นที่ใหม่ MLO ถนน ไฟ LOD และตรวจแบบที่เกมเห็นจริง | Place objects, build areas, MLOs, roads, lights and LODs, and check them the way the game sees them |
| [`skills/prop-pipeline`](skills/prop-pipeline) | สร้าง prop (.ydr + .ytyp) จากรูปหรือโมเดลผ่าน Blender + Sollumz แล้วตรวจอัตโนมัติ | Build a prop from a picture or model through Blender + Sollumz and verify it automatically |

`tools/` เครื่องมือ C# และสคริปต์ช่วย (CodeWalker, collision, วัดแสงกลางคืน) · helper tools (CodeWalker, collision, night light check).
`docs/LESSONS.md` บทเรียนจากงานจริง: อ่านก่อนเริ่มงานแรก · lessons from real builds: read before the first job.

## ติดตั้ง / Install

คัดลอกโฟลเดอร์ใน `skills/` ไปไว้ที่ `~/.claude/skills/` แล้วคงโฟลเดอร์ `tools/` ไว้ที่ตำแหน่งเดียวกับที่ README ในแต่ละสกิลบอก
Copy a folder from `skills/` into `~/.claude/skills/` and keep `tools/` where each skill README says.

ไม่มีไฟล์เกมและไม่มีไฟล์ .exe/.dll ในนี้ ต้อง build เอง (ดู `tools/*/README` และสคริปต์ `build`) และใช้ DLL ของ CodeWalker กับไฟล์เกมที่คุณมีสิทธิ์ใช้เอง
No game files and no .exe/.dll are included. Build the tools yourself and bring your own CodeWalker DLLs and legally owned game files.

## สกิลของคนอื่นที่เราใช้ / Third-party skills we use

ไม่ได้คัดลอกมาไว้ที่นี่ ติดตั้งจากต้นทางและดูไลเซนส์ของแต่ละตัวเอง · not copied here; install from the source and read each license.

- [superpowers](https://github.com/obra/superpowers) (obra): process skills for brainstorming, plans, TDD, verification
- [ponytail](https://github.com/DietrichGebert/ponytail) (DietrichGebert): smallest-change coding mode
- [impeccable](https://github.com/pbakaus/impeccable) (Paul Bakaus, Apache 2.0): UI design craft
- [ui-ux-pro-max](https://github.com/nextlevelbuilder/ui-ux-pro-max-skill) (nextlevelbuilder, MIT): UI/UX design intelligence
- unslop (Damir Sokolovsky, [@heydamir](https://x.com/heydamir), CC BY 4.0): de-slop UI passes; get it from the author's repo `heydamir/unslop`

## License

MIT, see [LICENSE](LICENSE). Third-party items above keep their own licenses.
