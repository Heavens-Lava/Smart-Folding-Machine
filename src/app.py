"""Entry point for the Folding Machine UI prototype."""
import os
import sys
from pathlib import Path

from PySide6.QtCore import Qt, QUrl
from PySide6.QtWidgets import QApplication
from PySide6.QtQml import QQmlApplicationEngine

from .backend.backend import Backend


def main(argv=None):
    argv = argv or sys.argv[1:]
    kiosk = False
    if "--kiosk" in argv:
        kiosk = True

    # High DPI scaling is enabled by default in Qt 6, no need to set it
    app = QApplication(sys.argv)

    # locate QML
    root = Path(__file__).parent / "ui"
    qml_file = root / "Main.qml"
    if not qml_file.exists():
        print("Cannot find QML file:", qml_file)
        sys.exit(1)

    engine = QQmlApplicationEngine()

    backend = Backend(simulator=True)
    # expose backend to QML as `backend`
    engine.rootContext().setContextProperty("backend", backend)

    # Add import path for QML modules (Theme singleton, etc.)
    engine.addImportPath(str(root))

    engine.load(QUrl.fromLocalFile(str(qml_file)))

    if not engine.rootObjects():
        print("Failed to load QML UI")
        sys.exit(1)

    root_obj = engine.rootObjects()[0]
    if kiosk:
        try:
            root_obj.showFullScreen()
        except Exception:
            # fallback: set maximized
            root_obj.showMaximized()

    return app.exec()


if __name__ == "__main__":
    raise SystemExit(main())
