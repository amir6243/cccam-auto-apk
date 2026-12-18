#!/usr/bin/env python3
import os, sys, re

def inject_oscam(lines, target="/etc/tuxbox/config/oscam.server"):
    blocks = []
    for raw in lines:
        m = re.match(r'^C:\s*(\S+)\s+(\d+)\s+(\S+)\s+(\S+)', raw.strip())
        if not m:
            continue
        host, port, user, pwd = m.groups()
        blocks.append(
            f"[reader]\nlabel = cccam_{host}_{port}\nenable = 1\nprotocol = cccam\n"
            f"device = {host},{port}\nuser = {user}\npassword = {pwd}\n"
            f"group = 1\ncccversion = 2.3.2\ninactivitytimeout = -1\nreconnecttimeout = 5\n"
        )
    if not blocks:
        return 0
    os.makedirs(os.path.dirname(target), exist_ok=True)
    existing = open(target, errors="ignore").read() if os.path.exists(target) else ""
    existing = re.sub(r'(?ms)^\[reader\]\nlabel = cccam_.*?(?=\n\[reader\]|\Z)', '', existing).strip()
    out = (existing + "\n\n" + "\n".join(blocks)).strip() + "\n"
    open(target, "w").write(out)
    return len(blocks)

if __name__ == "__main__":
    src = sys.argv[1] if len(sys.argv) > 1 else "cccam.txt"
    dst = sys.argv[2] if len(sys.argv) > 2 else "/etc/tuxbox/config/oscam.server"
    lines = open(src, errors="ignore").read().splitlines() if os.path.exists(src) else []
    print("INJECTED=", inject_oscam(lines, dst))
