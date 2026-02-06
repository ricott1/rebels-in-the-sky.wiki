#!/bin/bash

# Convert wiki markdown files to styled HTML pages
# Output goes to html/ directory

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
OUT_DIR="$SCRIPT_DIR/html"

mkdir -p "$OUT_DIR"
rm -f "$OUT_DIR"/*.html

# Convert images to webp
if [ -d "$SCRIPT_DIR/images" ]; then
  mkdir -p "$OUT_DIR/images"
  for img in "$SCRIPT_DIR"/images/*.png; do
    [ -f "$img" ] || continue
    name="$(basename "$img" .png)"
    cwebp "$img" -o "$OUT_DIR/images/${name}.webp" -quiet
  done
fi

# Collect page names for navigation (pinned pages first, rest alphabetical)
PAGES=("Creating-a-crew" "First-steps")
for file in "$SCRIPT_DIR"/*.md; do
  basename="$(basename "$file" .md)"
  [ "$basename" = "Creating-a-crew" ] && continue
  [ "$basename" = "First-steps" ] && continue
  PAGES+=("$basename")
done

# Build nav HTML
build_nav() {
  local current="$1"
  local nav='<nav>\n'
  nav+='  <a class="nav-title" href="index.html">Rebels in the Sky</a>\n'
  for page in "${PAGES[@]}"; do
    [ "$page" = "Home" ] && continue
    local label="${page//-/ }"
    local class=""
    if [ "$page" = "$current" ]; then
      class=' class="active"'
    fi
    nav+="  <a href=\"${page}.html\"${class}>${label}</a>\n"
  done
  nav+='</nav>'
  echo -e "$nav"
}

for file in "$SCRIPT_DIR"/*.md; do
  basename="$(basename "$file" .md)"
  title="${basename//-/ }"
  if [ "$basename" = "Home" ]; then
    outfile="$OUT_DIR/index.html"
  else
    outfile="$OUT_DIR/${basename}.html"
  fi

  # Convert markdown to HTML fragment using marked
  body=$(marked --gfm < "$file")

  # Rewrite wiki-style links: (Page-name) -> (Page-name.html)
  # Match href="Page-name" where Page-name doesn't contain . / : (i.e. not already a URL or file)
  body=$(echo "$body" | sed -E 's/href="([^":.\/]+)"/href="\1.html"/g')
  body=$(echo "$body" | sed 's/href="Home\.html"/href="index.html"/g')
  # Rewrite image extensions to webp
  body=$(echo "$body" | sed 's/\.png/\.webp/g')

  nav_html=$(build_nav "$basename")

  cat > "$outfile" <<HTMLEOF
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>${title} - Rebels in the Sky Wiki</title>
  <link rel="stylesheet" href="style.css">
</head>
<body>
${nav_html}
<main>
${body}
</main>
</body>
</html>
HTMLEOF

  echo "Generated: $(basename "$outfile")"
done

echo "Done. Generated ${#PAGES[@]} pages in $OUT_DIR/"
