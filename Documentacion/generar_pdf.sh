#!/bin/bash
# Imprime documentacion.html a «Champions - documentación.pdf» con Chrome sin ventana.
set -euo pipefail
cd "$(dirname "$0")"
CHROME="${CHROME:-/Applications/Google Chrome.app/Contents/MacOS/Google Chrome}"
[ -x "$CHROME" ] || CHROME="$(command -v google-chrome || command -v chromium)"
"$CHROME" --headless=new --disable-gpu --no-pdf-header-footer --allow-file-access-from-files \
  --print-to-pdf="Champions - documentación.pdf" "file://$PWD/documentacion.html" 2>/dev/null
echo "✓ Champions - documentación.pdf"
