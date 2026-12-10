#!/usr/bin/env bash
# Builds the site: every Markdown page in content/ becomes an HTML page in site/,
# at the same path. Everything else in content/ (images) is copied as is.
set -euo pipefail
cd "$(dirname "$0")"

rm -rf site
mkdir -p site
cp style.css _redirects site/

# Copy images and other non-Markdown files, keeping their folders.
(cd content && find . -type f ! -name '*.md' ! -path './.obsidian/*' -exec cp --parents {} ../site/ \;)

find content -name '*.md' ! -path 'content/.obsidian/*' -print0 |
  while IFS= read -r -d '' page; do
    rel=${page#content/}        # part-1/hello-world.md
    out=site/${rel%.md}.html    # site/part-1/hello-world.html
    dir=$(dirname "$rel")       # part-1, or "." for top-level pages

    # Relative path from this page back to the site root: "" or "../" or "../../"
    root=""
    if [[ $dir != . ]]; then
      root=$(sed -E 's#[^/]+#..#g; s#$#/#' <<< "$dir")
    fi

    mkdir -p "$(dirname "$out")"
    pandoc "$page" \
      --from commonmark_x+alerts \
      --to html5 \
      --template template.html \
      --lua-filter links.lua \
      --metadata lang=en-CA \
      --variable root="$root" \
      --output "$out"
  done

echo "Built site/"
