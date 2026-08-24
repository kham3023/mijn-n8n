#!/bin/sh
# Maakt van index.html een fragment dat als Claude Artifact gepubliceerd kan worden.
# Claude zet er zelf <!doctype>, <html>, <head> en <body> omheen, dus die halen we eruit.
set -e
bron="${1:-index.html}"
doel="${2:-dist/borrel.html}"
mkdir -p "$(dirname "$doel")"
awk '
  /<!-- ARTIFACT:BEGIN -->/ { aan = 1; next }
  /<!-- ARTIFACT:END -->/   { aan = 0; next }
  aan && $0 ~ /^<\/head>$/  { next }
  aan && $0 ~ /^<body>$/    { next }
  aan                       { print }
' "$bron" > "$doel"
echo "geschreven: $doel ($(wc -l < "$doel") regels)"
