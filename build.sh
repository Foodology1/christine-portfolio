#!/bin/sh
# Builds the portfolio site into out/christine-portfolio
set -e
python3 -m zipfile -e 'Christine Portfolio Website.zip' out
D=out/christine-portfolio
cp index.html "$D/index.html"
for f in hub-demo*.mp4; do [ -f "$f" ] && cp "$f" "$D/hub-demo.mp4"; done
for f in hub-demo*.jpg; do [ -f "$f" ] && cp "$f" "$D/hub-demo-poster.jpg"; done
true
