# anim-pipeline
**EN:** Claude Code skill that makes and checks FiveM / GTA V animations (`.ycd`): from keyframe code, CMU mocap, Blender or a dance video, with an automatic gate, renders, a Lua anim checker and a camera shot preview.
**TH:** สกิลทำและตรวจอนิเมชั่น FiveM / GTA V (`.ycd`) ให้ Claude Code: ทำจากโค้ดคีย์เฟรม mocap ของ CMU Blender หรือคลิปท่าเต้น มีตัวตรวจอัตโนมัติ ภาพเรนเดอร์ ตัวเช็คชื่อท่าในสคริปต์ Lua และพรีวิวมุมกล้อง

ต้องมี: Windows, Python 3, CodeWalker DLL, สกิล `prop-pipeline`, ไฟล์ ped ที่แตกจากเกมของคุณเอง (บางส่วนต้องมี Blender + Sollumz, MediaPipe, ffmpeg) · Needs: Windows, Python 3, CodeWalker DLLs, the `prop-pipeline` skill, the freemode ped extracted from your own game; some parts need Blender with Sollumz, MediaPipe, ffmpeg and the `map-pipeline` skill.

ติดตั้ง / Install:

```bash
cp -r skills/anim-pipeline skills/prop-pipeline ~/.claude/skills/
pip install numpy pillow scipy imageio-ffmpeg
export EZ_CW_DIR=<CodeWalker DLL folder> PED_REF_M=<folder with mp_m_freemode_01.yft.xml>
```

ใช้ครั้งแรก / First use:

```bash
python -I ~/.claude/skills/anim-pipeline/scripts/selftest.py
```

ใช้เฉพาะคลิปวิดีโอที่คุณมีสิทธิ์ใช้ ไม่มีไฟล์เกมและไม่มีโมเดล AI แนบ · Use only videos you have the right to use. No game files and no model weights are included.
License: MIT. CMU mocap (free to use, do not resell the files) and MediaPipe models (Apache 2.0) are downloaded by you.
