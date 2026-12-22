# car-pipeline
**EN:** Claude Code skill that builds a new FiveM / GTA V car (`.yft`, `_hi.yft`, `.ytd`, metas) or edits a game car in headless Blender, checks it with an offline drive harness, and paints liveries on the car's UV template.
**TH:** สกิลสร้างรถ FiveM / GTA V ใหม่ทั้งคัน (หรือแก้รถเกม) ด้วย Blender แบบไม่เปิดหน้าต่าง ตรวจด้วยตัวจำลองการขับแบบออฟไลน์ และวาดลายรถบน UV ของรถ

ต้องมี: Windows, Blender + Sollumz, CodeWalker DLL, Python 3, สกิล `prop-pipeline` และไฟล์รถเกมที่คุณแตกเอง · Needs: Windows, Blender with Sollumz, CodeWalker DLLs, Python 3 (numpy, Pillow, scipy), the `prop-pipeline` skill, and game car files you extract yourself.

ติดตั้ง / Install:

```bash
cp -r skills/car-pipeline skills/prop-pipeline ~/.claude/skills/
pip install numpy pillow scipy
export EZ_CW_DIR=<CodeWalker DLL folder> CAR_VANILLA=<your extracts> BLENDER=<blender executable>
```

ใช้ครั้งแรก / First use: อ่าน `SKILL.md` แล้ว `reference.md` จากนั้นรัน · read `SKILL.md` and `reference.md`, then:

```bash
python -I ~/.claude/skills/car-pipeline/scripts/selftest.py
```

ตัวตรวจผ่านยังไม่ได้แปลว่าพร้อม การขับ ความเสียหาย และไฟตอนกลางคืนต้องลองในเกมจริง · A passing harness is not proof: drive it in game.
License: MIT. ไม่มีไฟล์เกมแนบ · No game files included.
