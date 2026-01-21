# Folding Machine UI (Prototype)

Simple prototype UI for a clothes-folding machine built for Raspberry Pi 5.

Stack
- Python 3.11+
- PySide6 (Qt Quick / QML)
- OpenCV (camera detection)
- pyserial (Arduino comms)

Quick start (on the Pi)

1. Create a virtualenv and install requirements:

```bash
python3 -m venv venv
source venv/bin/activate
pip install -r requirements.txt
```

2. Run the prototype:

```bash
python -m src.app
```

Notes
- The backend defaults to `simulator` mode so you can run without hardware.
- When your touchscreen arrives, adjust scaling in `src/app.py` or in `src/ui/Main.qml`.

Layout
- `src/app.py` — application entry
- `src/backend/` — backend services (hardware, camera, state)
- `src/ui/` — QML screens

Next steps
- Add camera-based folding detection in `src/backend/camera.py`.
- Implement Arduino GPIO protocol in `src/backend/hardware.py` once wiring is ready.
