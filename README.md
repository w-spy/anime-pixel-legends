# Itai Dex — Anime Pixel Legends

**Itai Dex** คือฮับ (Hub) สำหรับเกม **Anime Pixel Legends** บน Roblox — เฟสแรกแจกฟรี

## วิธีใช้งาน

คัดลอกโค้ดด้านล่างไปวางในช่องรันสคริปต์ของ Executor แล้วกด Execute:

```lua
loadstring(game:HttpGet("https://raw.githubusercontent.com/w-spy/anime-pixel-legends/main/loader.lua"))()
```

- ใช้ได้เฉพาะในเกม **Anime Pixel Legends** (GameId `10774764208`)
- ต้องใช้ Executor ที่รองรับ `HttpGet`, `writefile`, `readfile`, `isfile`, `getcustomasset`, `loadstring` (เช่น Real)
- ต้องต่ออินเทอร์เน็ต ครั้งแรก loader จะดาวน์โหลดไฟล์ที่จำเป็นไปเก็บไว้ใน workspace ของ Executor
- บรรทัด loader ด้านบนจะใช้ได้เหมือนเดิมในทุกเวอร์ชันต่อไป ไม่ต้องเปลี่ยนลิงก์

## การอัปเดต

- loader จะเช็ก `version.txt` และดาวน์โหลดตัวฮับเวอร์ชันล่าสุดให้อัตโนมัติ
- เวอร์ชันปัจจุบัน: `V1.1`

## โครงสร้างไฟล์ในรีโป

| ไฟล์ | หน้าที่ |
| --- | --- |
| `loader.lua` | ตัวโหลดหลัก (จุดเข้าเดียวของผู้ใช้) |
| `version.txt` | เลขเวอร์ชันล่าสุดของตัวฮับ |
| `payload/` | ตัวฮับที่ obfuscate แล้ว |
| `assets/` | ไฟล์ภาพโลโก้และชื่อแบรนด์ Itai Dex |

## ประกาศ

- เฟสแรก (`V1.1`) ใช้งานฟรี ไม่มีระบบคีย์
- ในอนาคตอาจเพิ่มระบบคีย์/สิทธิ์การใช้งาน โดยบรรทัด loader เดิมยังใช้ได้เหมือนเดิม
- ห้ามนำไปขายต่อ รีแพ็ก แก้ไข หรืออ้างสิทธิ์เป็นของตัวเอง — ดูรายละเอียดใน `LICENSE`

© 2026 w-spy — All Rights Reserved.
