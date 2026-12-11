#!/bin/sh
# Regenerate Jason-Thye-Resume.pdf from resume.html with headless Chrome.
# Usage: ./make-resume-pdf.sh   (serves this folder on :8765 while it runs)
set -e
cd "$(dirname "$0")"
CHROME="/Applications/Google Chrome.app/Contents/MacOS/Google Chrome"
PROFILE="$(mktemp -d)"
python3 -m http.server 8765 >/dev/null 2>&1 & SERVER=$!
trap 'kill $SERVER 2>/dev/null; rm -rf "$PROFILE"' EXIT
sleep 1
"$CHROME" --headless=new --disable-gpu --no-first-run --user-data-dir="$PROFILE" \
  --no-pdf-header-footer --virtual-time-budget=8000 \
  --print-to-pdf="$PWD/Jason-Thye-Resume.pdf" http://localhost:8765/resume.html
echo "Wrote Jason-Thye-Resume.pdf"
