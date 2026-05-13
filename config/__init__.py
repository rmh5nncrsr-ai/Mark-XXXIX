# config/__init__.py
import json
import platform
from pathlib import Path

_CONFIG_PATH = Path(__file__).parent / "api_keys.json"

def get_config() -> dict:
    with open(_CONFIG_PATH, "r", encoding="utf-8") as f:
        return json.load(f)


def _detect_os() -> str:
    system_name = platform.system()
    if system_name == "Darwin":
        return "mac"
    if system_name == "Windows":
        return "windows"
    return "linux"


def get_os() -> str:
    """Returns: 'windows' | 'mac' | 'linux'"""
    try:
        os_name = get_config().get("os_system", "").lower().strip()
        if os_name in {"windows", "mac", "linux"}:
            return os_name
    except Exception:
        pass
    return _detect_os()

def is_windows() -> bool: return get_os() == "windows"
def is_mac()     -> bool: return get_os() == "mac"
def is_linux()   -> bool: return get_os() == "linux"