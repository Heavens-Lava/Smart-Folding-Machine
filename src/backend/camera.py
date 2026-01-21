from PySide6.QtCore import QObject, Signal
import cv2
import logging


class CameraChecker(QObject):
    camera_available = Signal(bool)

    def __init__(self, parent=None, index=0):
        super().__init__(parent)
        self.index = index

        # Try to silence OpenCV internal logging (may be unavailable on older builds)
        try:
            if hasattr(cv2, 'utils') and hasattr(cv2.utils, 'logging'):
                cv2.utils.logging.setLogLevel(cv2.utils.logging.LOG_LEVEL_ERROR)
        except Exception:
            # fallback: disable logging from Python's logging for cv2 if present
            logging.getLogger('cv2').setLevel(logging.ERROR)

    def start(self):
        # Run a single, quiet check. If you need periodic checks, call this repeatedly.
        self.check_once()

    def check_once(self):
        """Attempt to open the camera quietly and emit availability.

        This method intentionally avoids printing or raising errors so the
        application UI can simply display the camera state without spammy logs.
        """
        cap = None
        ok = False
        try:
            cap = cv2.VideoCapture(self.index)
            if cap is not None and cap.isOpened():
                # try reading a single frame (non-blocking) to confirm device works
                ret, _ = cap.read()
                ok = bool(ret)
            else:
                ok = False
        except Exception:
            ok = False
        finally:
            try:
                if cap is not None:
                    cap.release()
            except Exception:
                pass

        self.camera_available.emit(bool(ok))
