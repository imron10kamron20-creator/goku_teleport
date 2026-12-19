# Goku Teleport

[English](README.md) | **O'zbekcha**

Webcam uchun "Goku teleport" effekti: **ikki barmoqni (ko'rsatkich + o'rta) peshonaga qo'yib turing** — siz kadrdan g'oyib bo'lasiz. Yana shu ishorani qilsangiz — qaytib paydo bo'lasiz. Teleport paytida komiks uslubidagi vertikal chiziqlar chiqadi va ovoz (`assets/teleport.MP3`) chalinadi.

Natijani virtual webcam (OBS Virtual Camera / Unity Capture) orqali Zoom, Google Meet, Discord, Telegram va boshqa dasturlarga uzatish mumkin.

## Qanday ishlaydi

1. **Kamera tanlash** — dastur 0–9 indeksdagi kameralarni ko'rsatadi, siz keraklisini tanlaysiz.
2. **Ishora vaqti** — ishorani necha soniya ushlab turish kerakligini so'raydi (standart: `1` soniya).
3. **Fonni olish** — 4 soniya kadrdan chiqib turing. Dastur bo'sh xonani (fonni) eslab qoladi.
4. **Ishorani aniqlash** — MediaPipe yordamida yuz (BlazeFace) va qo'l (Hand Landmarker) topiladi. Ko'rsatkich va o'rta barmoq to'g'ri va bir-biriga yopishgan, qolgan barmoqlar bukilgan, uchlari peshona sohasida bo'lsa — ishora qabul qilinadi.
5. **Teleport** — odam segmentatsiya modeli bilan ajratiladi, kadr saqlangan fon bilan almashtiriladi va 0.25 soniyalik effekt o'ynaydi. Qayta ishlatish uchun avval ishorani qo'yib yuborish kerak.

## Fayllar

| Fayl | Vazifasi |
|---|---|
| `goku_teleport.py` | Asosiy dastur: kamera, fon, ishora aniqlash, virtual kamera |
| `goku_effect.py` | Ishorani tekshirish (`fingers_on_forehead`), vaqt nazorati (`GokuGestureGate`), teleport effekti (`GokuTeleport`) |
| `goku_settings.py` | Ishora vaqtini so'rovchi oyna |
| `teleport_sound.py` | Ovozni chalish (pygame yoki ffplay) |
| `mediapipe_log_filter.py` | MediaPipe'ning keraksiz ogohlantirishini konsoldan yashiradi |
| `test_goku_effect.py` | Unit testlar |
| `hand_landmarker.task`, `models/` | MediaPipe modellari (yo'q bo'lsa avtomatik yuklab olinadi) |
| `AVVIA.bat` | Windows uchun bir bosishda ishga tushirish |

## Ishga tushirish

### Eng oson yo'l (Windows)

`AVVIA.bat` faylini ikki marta bosing. U o'zi `.venv` yaratadi, kutubxonalarni o'rnatadi va dasturni ochadi.

### Qo'lda

```powershell
python -m venv .venv
.\.venv\Scripts\python.exe -m pip install -r requirements.txt
.\.venv\Scripts\python.exe goku_teleport.py
```

Talablar: Python 3.11 yoki 3.12, webcam. Virtual kamera uchun — [OBS Studio](https://obsproject.com/) (u bilan OBS Virtual Camera drayveri o'rnatiladi).

### Parametrlar

```powershell
.\.venv\Scripts\python.exe goku_teleport.py --camera 0 --delay 1 --fullscreen
```

| Parametr | Ma'nosi |
|---|---|
| `--camera N` | Kamera indeksi (menyuni o'tkazib yuboradi) |
| `--delay S` | Ishorani ushlab turish vaqti, soniya (menyuni o'tkazib yuboradi) |
| `--width`, `--height` | Video o'lchami (standart 960x540) |
| `--fps` | Virtual kamera FPS (1–120, standart 30) |
| `--fullscreen` | To'liq ekranda ochish |
| `--no-mirror` | Tasvirni oynadek aylantirmaslik |
| `--no-virtual-camera` | Virtual kamerani o'chirish |
| `--virtual-backend obs\|unitycapture` | Virtual kamera drayverini tanlash |
| `--gesture-debug` | Aniqlash holatini konsolga chiqarish |

### Klavishlar

| Klavish | Amal |
|---|---|
| `SPACE` | Fonni qaytadan olish |
| `F` | To'liq ekran yoqish/o'chirish |
| `Q` / `Esc` | Chiqish |

### Testlar

```powershell
.\.venv\Scripts\python.exe -m unittest test_goku_effect -v
```

## Maslahatlar

- Fon olinayotganda kadrda hech kim bo'lmasin va kamera qimirlamasin — aks holda "g'oyib bo'lganda" izingiz qoladi.
- Yorug'lik yaxshi bo'lsin, yuzingiz kameraga to'g'ri qarasin.
- Ishora ishlamasa `--gesture-debug` bilan ishga tushirib, yuz va qo'l topilayotganini tekshiring.
- "Webcam N non disponibile" xatosi — kamerani boshqa dastur band qilgan; uni yoping yoki boshqa `--camera` sinab ko'ring.
