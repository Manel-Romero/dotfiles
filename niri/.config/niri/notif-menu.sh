#!/usr/bin/env bash

python3 - << 'EOF'
import json
import subprocess

def run_json(args):
    try:
        out = subprocess.check_output(args, text=True, stderr=subprocess.DEVNULL)
        data = json.loads(out)
        if isinstance(data, list):
            return data
        if isinstance(data, dict) and "data" in data and data["data"]:
            return data["data"][0]
        return []
    except Exception:
        return []

def field(n, *keys):
    for k in keys:
        v = n.get(k)
        if isinstance(v, dict):
            return v.get("data", "")
        if v is not None:
            return v
    return ""

active = run_json(["makoctl", "list", "-j"])
history = run_json(["makoctl", "history", "-j"])

lines = []
for n in active:
    app = str(field(n, "app_name", "app-name"))
    summary = str(field(n, "summary")).replace("\n", " ")
    body = str(field(n, "body")).replace("\n", " ")
    line = f"● [{app}] {summary}" + (f" — {body}" if body else "")
    lines.append(line)

for n in history:
    app = str(field(n, "app_name", "app-name"))
    summary = str(field(n, "summary")).replace("\n", " ")
    body = str(field(n, "body")).replace("\n", " ")
    line = f"○ [{app}] {summary}" + (f" — {body}" if body else "")
    lines.append(line)

if lines:
    mesg = "󰂚  Notifications\n\n" + "\n".join(lines)
    button = "󰎟  Clear all notifications"
else:
    mesg = "󰂛  No notifications"
    button = "󰅖  Close"

proc = subprocess.run(
    [
        "fuzzel",
        "-d",
        "--hide-prompt",
        "--no-icons",
        "--anchor=center",
        "--width=58",
        "--lines=6",
        "--horizontal-pad=32",
        "--vertical-pad=24",
        "--inner-pad=16",
        "--line-height=36",
        "--border-width=1",
        "--border-radius=10",
        "--border-color=53416bff",
        "--background-color=1e1726f5",
        "--message-color=f3ecf8ff",
        "--selection-color=3a2d4aff",
        "--selection-text-color=ff7eb6ff",
        "--selection-radius=8",
        "--mesg-mode=wrap",
        f"--mesg={mesg}",
    ],
    input=button,
    text=True,
    capture_output=True,
)

if proc.returncode == 0 and lines and "Clear" in proc.stdout:
    subprocess.run(["makoctl", "dismiss", "-a", "-h"], stderr=subprocess.DEVNULL)
    subprocess.run(["pkill", "-x", "mako"], stderr=subprocess.DEVNULL)
    subprocess.Popen(["mako"], stdout=subprocess.DEVNULL, stderr=subprocess.DEVNULL, start_new_session=True)
EOF
