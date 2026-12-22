# fivemmap-skill

Claude Code skills and tools for FiveM / GTA V making (maps, props, cars, animations) and for UI and design work, shared by the EasyDev Community.
สกิล Claude Code และเครื่องมือสำหรับงาน FiveM / GTA V (แมพ พร็อพ รถ อนิเมชั่น) และงาน UI กับงานออกแบบ แจกฟรีโดยชุมชน EasyDev

## Skills / สกิล

| โฟลเดอร์ | ทำอะไร | What it does |
|---|---|---|
| [`skills/map-pipeline`](skills/map-pipeline) | วางของลงแมพ (.ymap) สร้างพื้นที่ใหม่ MLO ถนน ไฟ LOD และตรวจแบบที่เกมเห็นจริง | Place objects, build areas, MLOs, roads, lights and LODs, and check them the way the game sees them |
| [`skills/prop-pipeline`](skills/prop-pipeline) | สร้าง prop (.ydr + .ytyp) จากรูปหรือโมเดลผ่าน Blender + Sollumz แล้วตรวจอัตโนมัติ | Build a prop from a picture or model through Blender + Sollumz and verify it automatically |
| [`skills/car-pipeline`](skills/car-pipeline) | สร้างรถใหม่หรือแก้รถเกม ตรวจด้วยตัวจำลองการขับ และวาดลายรถบน UV | Build or edit a car, check it with an offline drive harness, paint liveries on the UV template |
| [`skills/anim-pipeline`](skills/anim-pipeline) | ทำและตรวจอนิเมชั่น .ycd จากคีย์เฟรม mocap หรือคลิปท่าเต้น | Make and check .ycd animations from keyframes, mocap or a dance video |
| [`skills/ui-craft`](skills/ui-craft) | กันหน้าจอ UI ดูเป็นงาน AI และวัดจากหน้าจริง | Keep a UI from looking AI-made, with measurable checks |
| [`skills/verify-ui`](skills/verify-ui) | เปิดดูหน้าจริงก่อนบอกว่าเสร็จ และเทียบกับต้นแบบ | Look at the rendered page before calling it done, and diff it against a reference |
| [`skills/concept-art`](skills/concept-art) | ทำบอร์ดแบบให้เลือก: เขียน prompt ภาพและจัดภาพเป็นบอร์ดมีเลข | One numbered board of design options: image prompts and layout |

`tools/` เครื่องมือ C# และสคริปต์ช่วย (CodeWalker, collision, วัดแสงกลางคืน) · helper tools (CodeWalker, collision, night light check).
`docs/LESSONS.md` บทเรียนจากงานจริง: อ่านก่อนเริ่มงานแรก · lessons from real builds: read before the first job.

## ติดตั้ง / Install

คัดลอกโฟลเดอร์ใน `skills/` ไปไว้ที่ `~/.claude/skills/` แล้วคงโฟลเดอร์ `tools/` ไว้ที่ตำแหน่งเดียวกับที่ README ในแต่ละสกิลบอก
Copy a folder from `skills/` into `~/.claude/skills/` and keep `tools/` where each skill README says.

สกิลรถและอนิเมชั่นใช้ `cw.ps1` และ `textures.py` ของ `prop-pipeline` (คัดลอกไปคู่กัน) · car-pipeline and anim-pipeline use files from prop-pipeline: copy them side by side.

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
