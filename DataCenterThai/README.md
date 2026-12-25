# Thai translation for DataCenter Tycoon (unofficial)

ภาษาไทยสำหรับ DataCenter Tycoon (แฟนแปล ไม่ใช่ของทางการ)

Requires DCT ModKit 0.9.0 or newer. Contains a `.po` file, four fonts and a short Lua script (`main.lua`) for the settings. No DLLs.

Install: put this folder in `DataCenter Tycoon\DCTMods\DataCenterThai\` and restart the game.

ติดตั้ง: ลง DCT ModKit ก่อน แล้วคัดลอกโฟลเดอร์นี้ไปไว้ที่ `DataCenter Tycoon\DCTMods\DataCenterThai\` จากนั้นปิดเกมแล้วเปิดใหม่

## Settings / การตั้งค่า

Change them in ModRack Launcher, then restart the game. ตั้งค่าใน ModRack Launcher แล้วปิดเกมเปิดใหม่

- Thai font / ฟอนต์ภาษาไทย: Itim (default), IBM Plex Sans Thai, Sarabun, Prompt
- Thai text size / ขนาดตัวอักษรไทย: 90-120 % (default 100). Not yet confirmed to look different in the game. ยังไม่ได้ยืนยันว่าเห็นขนาดเปลี่ยนในเกมจริง

## What main.lua does

It reads the two settings when the game starts. It copies the chosen font from `fonts/` to `font.ttf` inside this mod's folder, and if the size is not 100 % it changes the scale of the game's fallback font, which draws the Thai letters. It does not use the network and does not touch the save game.

## Notes

- Unofficial fan translation, made with AI help. Technical terms (Server, Rack, GPU, Token, Compute, ...) and the names of tabs, machines and parts stay in English.
- Not every screen has been checked in the game. Please report anything that looks wrong.
- Co-op: testing
- The English game texts belong to the developer, Baqu. They are included only as the keys of this translation.
- Fonts, each under the SIL Open Font License 1.1 (license texts in `fonts/`): Itim (Cadson Demak, Pablo Impallari), IBM Plex Sans Thai (IBM), Sarabun (The Sarabun Project Authors), Prompt (Cadson Demak).
