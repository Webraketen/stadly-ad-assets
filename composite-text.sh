#!/usr/bin/env bash
# Sätter svensk copy på de textfria bakgrunderna med en riktig font.
# Stavningen kommer härifrån, inte från bildmodellen.
set -eu
# Användning: ./composite-text.sh <mapp med bg-c1.png, bg-c3.png, bg-c6.png>
SP="${1:?Ange mappen med bg-c1.png, bg-c3.png och bg-c6.png}"
OUT="$(cd "$(dirname "$0")" && pwd)"
BOLD="/System/Library/Fonts/HelveticaNeue.ttc"
AVENIR="/System/Library/Fonts/Avenir Next.ttc"

# ---- c1 Patagonia: vit fet rubrik över foto, mörk botten för läsbarhet ----
magick "$SP/bg-c1.png" \
  -resize 1024x1024^ -gravity center -extent 1024x1024 \
  \( -size 1024x1024 gradient:'rgba(0,0,0,0.55)-rgba(0,0,0,0.05)' \) \
  -compose over -composite \
  -font "$BOLD" -fill white \
  -gravity north \
  -pointsize 86 -annotate +0+150 'Anlita oss inte' \
  -pointsize 86 -annotate +0+250 'varje vecka.' \
  -pointsize 34 -annotate +0+380 'Varannan räcker för de flesta.' \
  -pointsize 34 -annotate +0+425 'Vi säger till.' \
  -gravity south -pointsize 40 -annotate +0+55 'Städly' \
  "$OUT/c1-patagonia-anlita-oss-inte.png"
echo "c1 klar"

# ---- c3 Who Gives A Crap: mörk teal text på pastellblock ----
magick "$SP/bg-c3.png" \
  -resize 1024x1024^ -gravity center -extent 1024x1024 \
  -font "$BOLD" -fill '#14504F' \
  -gravity north \
  -pointsize 68 -annotate +0+90 'Någon måste göra' \
  -pointsize 68 -annotate +0+172 'badrummet.' \
  -pointsize 52 -annotate +0+272 'Bra att det inte är du.' \
  -gravity south -pointsize 40 -annotate +0+50 'Städly' \
  "$OUT/c3-whogivesacrap-badrummet.png"
echo "c3 klar"

# ---- c6 ICA: undertextsraderna nedtill över foto ----
magick "$SP/bg-c6.png" \
  -resize 1024x1024^ -gravity center -extent 1024x1024 \
  \( -size 1024x1024 gradient:'rgba(0,0,0,0.02)-rgba(0,0,0,0.72)' \) \
  -compose over -composite \
  -font "$BOLD" -fill white \
  -gravity south \
  -pointsize 52 -annotate +0+215 '– Har du städat?' \
  -pointsize 52 -annotate +0+150 '– Nej. Inte du heller?' \
  -pointsize 34 -annotate +0+80 'Städly. Vi kommer på torsdag.' \
  "$OUT/c6-ica-torsdag.png"
echo "c6 klar"

for f in c1-patagonia-anlita-oss-inte c3-whogivesacrap-badrummet c6-ica-torsdag; do
  printf "%-36s %s\n" "$f" "$(sips -g pixelWidth -g pixelHeight "$OUT/$f.png" 2>/dev/null | awk '/pixel/{printf "%s ", $2}')"
done
