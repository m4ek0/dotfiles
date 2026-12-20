#!/bin/sh
S="$HOME/.config/com.bilingify.readest/settings.json"
C="$HOME/.cache/noctalia/readest.json"
[ -f "$S" ] && [ -f "$C" ] || exit 0
python3 -I - "$S" "$C" <<'PY'
import json, os, sys
path, colors = sys.argv[1:3]
s = json.load(open(path))
theme = {"name": "noctalia", "label": "Noctalia", "colors": json.load(open(colors))}
r = s.setdefault("globalReadSettings", {})
r["customThemes"] = [t for t in r.get("customThemes", []) if t.get("name") != "noctalia"] + [theme]
tmp = path + ".tmp"
json.dump(s, open(tmp, "w"), indent=2)
os.replace(tmp, path)
PY
