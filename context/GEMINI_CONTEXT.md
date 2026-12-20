# GEMINI_CONTEXT.md — ศูนย์กลางบริบทระหว่าง Gemini ↔ Antigravity

- **เจ้าของโปรเจกต์:** พ.จ.อ. ทศพล อุกฤษ (สัตหีบ, ชลบุรี)
- **แนวคิดหลัก:** Local-First, Free & Open-Source, ซิงก์ข้ามเครื่องผ่าน GitHub
- **เว็บไซต์โปรไฟล์ (GitHub Pages):** https://vadang13.github.io/
- **GitHub Repo:** https://github.com/vadang13/vadang13.github.io
- **Raw Context URL:** https://raw.githubusercontent.com/vadang13/vadang13.github.io/main/context/GEMINI_CONTEXT.md
- **Raw Projects JSON:** https://raw.githubusercontent.com/vadang13/vadang13.github.io/main/data/projects.json

## โครงสร้างไฟล์ในโปรเจกต์
- `index.html` — หน้าเว็บโปรไฟล์ Retro `vadang13` (ผูกค่าเริ่มต้น `ghUser = "vadang13"`, `ghRepo = "vadang13.github.io"`, `ghBranch = "main"`)
- `data/projects.json` — แหล่งข้อมูลโปรเจกต์กลาง (Single Source of Truth) ที่หน้าเว็บ `index.html`, Gemini และ Antigravity ใช้อ้างอิงร่วมกัน
- `context/GEMINI_CONTEXT.md` — ไฟล์บริบทกลางสำหรับส่งต่องานระหว่าง Gemini (ผ่าน Raw URL) และ Antigravity (ผ่าน Git)
- `sync.ps1` — สคริปต์ซิงก์ 1 คลิกสำหรับ Windows PowerShell (`git pull --rebase --autostash` → `git add .` → `git commit` → `git push`)
- `sync.sh` — สคริปต์ซิงก์ 1 คลิกสำหรับ WSL2 / Linux / macOS

## รายการโปรเจกต์ปัจจุบัน (7 โปรเจกต์)
1. **LINE PDF Bot (ค้นหาคำตอบจาก PDF แบบ Local)** [กำลังพัฒนา] (Automation & Bots) — LINE Messaging API, Python, Local PDF, Oracle Cloud Free
2. **Local-First AI Agents & Full-Stack Automation** [ใช้งานจริง] (AI & Agents) — Ollama, LM Studio, OpenClaw, Hermes Agent, n8n, Next.js, Supabase
3. **iPhone Morning Briefing Shortcut (Cherri)** [กำลังพัฒนา] (Automation & Bots) — Apple Shortcuts, Cherri, Antigravity, Google Calendar, Google Tasks
4. **AI Video & 9:16 Short Film Production Pipeline** [ผลิตงานต่อเนื่อง] (AI Video & Content) — Google Flow, ComfyUI (Flux), CapCut, Premiere Pro, FFmpeg, Prompt Skills
5. **YouTube Automation & 24/7 Live Multistreaming** [วิจัย & ทดลอง] (AI Video & Content) — FFmpeg, Linux VPS, CLI Uploader, OpenArt MCP, Multistream
6. **Legacy iPad mini Jailbreak & Revival Lab** [ทดลองปรับแต่ง] (Hardware & Tinkering) — iOS Jailbreak, Filza, AppSync Unified, Veteris, TubeRepair
7. **Weekly Gmail Auto-Cleanup & Digest** [ใช้งานประจำ] (Automation & Bots) — Gmail, Subscription Cleanup, Gemini Workflow

## กติกาการทำงานร่วมกัน (Gemini ↔ Antigravity)
1. ก่อนเริ่มงานบนเครื่องใดก็ตามใน Antigravity ให้รัน `git pull --rebase origin main` และอ่านไฟล์นี้ (`context/GEMINI_CONTEXT.md`) พร้อม `data/projects.json` ก่อนเสมอ
2. เมื่อเพิ่มหรือแก้ไขโปรเจกต์ ให้บันทึกอัปเดตลง `data/projects.json` และสรุปสถานะล่าสุดไว้ในหัวข้อ **บันทึกการอัปเดตล่าสุด** ด้านล่าง
3. เมื่อจบงานให้รัน `./sync.ps1` (Windows) หรือ `./sync.sh` (WSL2/Linux/Mac) เพื่อ `git push` ขึ้น GitHub
4. หน้าเว็บ `vadang13` บน GitHub Pages (https://vadang13.github.io/) และ Gemini สามารถดึง `data/projects.json` และ `GEMINI_CONTEXT.md` เวอร์ชันล่าสุดได้ทันทีทุกเครื่องผ่าน Raw URL

## บันทึกการอัปเดตล่าสุด (Latest Sync Log)
- **2026-12-20:** ตั้งค่าระบบโปรไฟล์ `vadang13`, โครงสร้าง `data/projects.json` (7 โปรเจกต์), ไฟล์บริบทกลาง `context/GEMINI_CONTEXT.md`, สคริปต์ซิงก์ `sync.ps1`/`sync.sh` และเปิดใช้งาน GitHub Pages ที่ `https://vadang13.github.io/` เรียบร้อยแล้ว
