"""Hardware interface abstraction.

Provides a Simulator mode and placeholders for real GPIO/serial comms.
"""
import sys
import time

class HardwareInterface:
    def __init__(self, simulator=True):
        self.simulator = simulator
        self._serial = None
        self._gpio = None
        if not simulator:
            try:
                import serial
                self._serial = serial
            except Exception:
                print("pyserial not available; falling back to simulator")
                self.simulator = True

    def send_command(self, cmd: str):
        if self.simulator:
            print(f"[SIM] send_command: {cmd}")
            return True
        # real implementation would write to serial/usb
        if self._serial:
            # placeholder; actual port & framing required
            print(f"[HW] would send via serial: {cmd}")
            return True
        return False

    def set_pin(self, pin: int, value: bool):
        if self.simulator:
            print(f"[SIM] set_pin {pin} -> {value}")
            return True
        # real GPIO operations go here
        return False
