"""Prints where the source code of every library in the iPhone bridge is. Both builds put it next to the program."""

import tomllib
lock = tomllib.load(open("uv.lock", "rb"))
print("Source code of the iPhone bridge in Wiresay")
print()
print("bridge.py here is the bridge itself, licensed under GPL-3.0 (see LICENSE).")
print("It is built with these libraries, at exactly these versions (also listed in uv.lock).")
print("Their source code is published on PyPI at the addresses below.")
print("If you cannot get it there, write to hello@wiresay.com and we will send it to you.")
print()
for p in sorted(lock["package"], key=lambda p: p["name"]):
    if "registry" in p.get("source", {}):  # the libraries; the bridge itself is the local project
        print(f"{p['name']} {p['version']}  https://pypi.org/project/{p['name']}/{p['version']}/#files")
