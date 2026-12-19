# Goku Teleport

**English** | [O'zbekcha](README.uz.md)

A "Goku teleport" effect for your webcam: **hold two fingers (index + middle) against your forehead** and you vanish from the frame. Make the same gesture again and you reappear. During the teleport, comic-style vertical streaks appear and a sound (`assets/teleport.MP3`) plays.

The output can be sent through a virtual webcam (OBS Virtual Camera / Unity Capture) to Zoom, Google Meet, Discord, Telegram and other apps.

## How it works

1. **Camera selection**: the program lists cameras at indexes 0–9 and you pick one.
2. **Gesture time**: it asks how many seconds the gesture must be held (default: `1` second).
3. **Background capture**: step out of the frame for 4 seconds. The program remembers the empty room (the background).
4. **Gesture detection**: MediaPipe finds the face (BlazeFace) and the hand (Hand Landmarker). The gesture is accepted when the index and middle fingers are straight and held together, the other fingers are bent, and the fingertips are in the forehead area.
5. **Teleport**: a person segmentation model separates you from the scene, the frame is replaced with the saved background, and a 0.25-second effect plays. To trigger it again, release the gesture first.

## Files

| File | Purpose |
|---|---|
| `goku_teleport.py` | Main program: camera, background, gesture detection, virtual camera |
| `goku_effect.py` | Gesture check (`fingers_on_forehead`), timing control (`GokuGestureGate`), teleport effect (`GokuTeleport`) |
| `goku_settings.py` | Dialog that asks for the gesture time |
| `teleport_sound.py` | Sound playback (pygame or ffplay) |
| `mediapipe_log_filter.py` | Hides an unneeded MediaPipe warning from the console |
| `test_goku_effect.py` | Unit tests |
| `hand_landmarker.task`, `models/` | MediaPipe models (downloaded automatically if missing) |
| `AVVIA.bat` | One-click launcher for Windows |

## Running

### Easiest way (Windows)

Double-click `AVVIA.bat`. It creates `.venv`, installs the libraries and starts the program.

### Manually

```powershell
python -m venv .venv
.\.venv\Scripts\python.exe -m pip install -r requirements.txt
.\.venv\Scripts\python.exe goku_teleport.py
```

Requirements: Python 3.11 or 3.12 and a webcam. For the virtual camera, install [OBS Studio](https://obsproject.com/) (it installs the OBS Virtual Camera driver).

### Options

```powershell
.\.venv\Scripts\python.exe goku_teleport.py --camera 0 --delay 1 --fullscreen
```

| Option | Meaning |
|---|---|
| `--camera N` | Camera index (skips the menu) |
| `--delay S` | How long to hold the gesture, in seconds (skips the menu) |
| `--width`, `--height` | Video size (default 960x540) |
| `--fps` | Virtual camera FPS (1–120, default 30) |
| `--fullscreen` | Open in fullscreen |
| `--no-mirror` | Don't mirror the image |
| `--no-virtual-camera` | Disable the virtual camera |
| `--virtual-backend obs\|unitycapture` | Choose the virtual camera driver |
| `--gesture-debug` | Print detection status to the console |

### Keys

| Key | Action |
|---|---|
| `SPACE` | Recapture the background |
| `F` | Toggle fullscreen |
| `Q` / `Esc` | Quit |

### Tests

```powershell
.\.venv\Scripts\python.exe -m unittest test_goku_effect -v
```

## Tips

- While the background is being captured, keep the frame empty and the camera still. Otherwise you'll leave a trace when you "vanish".
- Use good lighting and face the camera directly.
- If the gesture doesn't work, run with `--gesture-debug` and check that your face and hand are being detected.
- "Webcam N non disponibile" error: another program is using the camera. Close it or try a different `--camera`.
