SOURCES_EXTRA = ["CCcamGalaxy_free", "cccampremium"]
import re
from typing import Optional, Dict

def parse_cline(text: str) -> Optional[Dict[str, str]]:
    m = re.search(r'C:\s*([^\s]+)\s+(\d+)\s+([^\s]+)\s+([^\s<]+)', text)
    if not m:
        return None
    host, port, user, password = m.groups()
    return {"host": host, "port": port, "user": user, "password": password}

def parse_oscam_reader(text: str, label: str) -> Optional[Dict[str, str]]:
    dev = re.search(r'device\s*=\s*([^,\s]+)\s*,\s*(\d+)', text, re.I)
    user = re.search(r'user\s*=\s*([^\s]+)', text, re.I)
    pwd = re.search(r'password\s*=\s*([^\s]+)', text, re.I)
    if dev and user and pwd:
        return {
            "label": label,
            "protocol": "cccam",
            "host": dev.group(1),
            "port": dev.group(2),
            "user": user.group(1),
            "password": pwd.group(1),
        }
    return None

def extract_reader(raw_text: str, label: str, mode: str) -> Optional[Dict[str, str]]:
    if mode in ("oscam_or_cline", "oscam_prefer"):
        reader = parse_oscam_reader(raw_text, label)
        if reader:
            return reader
    cline = parse_cline(raw_text)
    if cline:
        return {"label": label, "protocol": "cccam", **cline}
    return parse_oscam_reader(raw_text, label)
