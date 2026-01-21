from PySide6.QtCore import QObject, Signal, Slot, Property, QTimer
import threading
import time

from .hardware import HardwareInterface
from .camera import CameraChecker


class Backend(QObject):
    cameraChanged = Signal(bool)
    modeChanged = Signal(str)
    progressChanged = Signal(int)

    def __init__(self, simulator=True, parent=None):
        super().__init__(parent)
        self._simulator = simulator
        self._mode = "idle"
        self._progress = 0
        self._camera_connected = False

        self.hardware = HardwareInterface(simulator=simulator)
        self.camera_checker = CameraChecker()
        self.camera_checker.camera_available.connect(self._on_camera_available)

        # perform a single, quiet initial camera check (no repeating timer by default)
        self.camera_checker.check_once()

        # If you want periodic checks, call `startCamera()` from the UI which will
        # perform a single check now (and could be extended to start a timer).
        self._camera_timer = None

        self._run_timer = None

    @Property(bool, notify=cameraChanged)
    def cameraConnected(self):
        return self._camera_connected

    @Property(str, notify=modeChanged)
    def mode(self):
        return self._mode

    @Property(int, notify=progressChanged)
    def progress(self):
        return self._progress

    @Slot()
    def startCamera(self):
        self.camera_checker.start()

    @Slot(str)
    def startMode(self, mode_name: str):
        if self._mode != "idle":
            return
        self._mode = mode_name
        self.modeChanged.emit(self._mode)
        self._progress = 0
        self.progressChanged.emit(self._progress)

        # simulate a run in a background thread
        def run_sim():
            for i in range(1, 101):
                time.sleep(0.08)
                self._progress = i
                self.progressChanged.emit(self._progress)
            self._mode = "idle"
            self.modeChanged.emit(self._mode)

        t = threading.Thread(target=run_sim, daemon=True)
        t.start()

    @Slot()
    def stop(self):
        # For simulator we just set state back to idle
        self._mode = "idle"
        self.modeChanged.emit(self._mode)

    def _on_camera_available(self, available: bool):
        self._camera_connected = available
        self.cameraChanged.emit(available)
