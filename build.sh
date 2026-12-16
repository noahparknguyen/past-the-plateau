#!/usr/bin/env bash
# Builds the site: every Markdown page in content/ becomes an HTML page in site/,
# at the same path. Everything else in content/ (images) is copied as is.
set -euo pipefail
cd "$(dirname "$0")"

site=https://past-the-plateau.noahpn.dev

rm -rf site
mkdir -p site
cp -r style.css _redirects _headers fonts site/

# Copy images and other non-Markdown files, keeping their folders.
(cd content && find . -type f ! -name '*.md' ! -path './.obsidian/*' -exec cp --parents {} ../site/ \;)

find content -name '*.md' ! -path 'content/.obsidian/*' -print0 |
  while IFS= read -r -d '' page; do
    rel=${page#content/}        # chapter-1.md, or folder/page.md
    out=site/${rel%.md}.html    # site/chapter-1.html
    dir=$(dirname "$rel")       # "." for top-level pages

    # Relative path from this page back to the site root: "" or "../" or "../../"
    root=""
    if [[ $dir != . ]]; then
      root=$(sed -E 's#[^/]+#..#g; s#$#/#' <<< "$dir")
    fi

    # The 404 page is served at any address without a file, such as /a/b, so its
    # links start at the root, and it has no address of its own to share.
    page_vars=()
    if [[ $rel == 404.md ]]; then
      root=/
    else
      page_vars+=(--variable "url=$site/${rel%.md}.html")
    fi

    # Chapters link to the chapters numbered one before and one after, when those exist.
    nav=()
    if [[ $rel =~ ^chapter-([0-9]+)\.md$ ]]; then
      n=${BASH_REMATCH[1]}
      nav+=(--variable chapter=true)
      for side in prev next; do
        if [[ $side == prev ]]; then m=$((n - 1)); else m=$((n + 1)); fi
        if [[ -f content/chapter-$m.md ]]; then
          nav+=(--variable "$side=chapter-$m.html" --variable "$side-number=$m")
        fi
      done
    fi

    mkdir -p "$(dirname "$out")"
    pandoc "$page" \
      --from commonmark_x+alerts \
      --to html5 \
      --template template.html \
      --lua-filter links.lua \
      --lua-filter footnotes.lua \
      --highlight-style highlight.theme \
      --metadata lang=en-CA \
      --variable root="$root" \
      "${page_vars[@]}" \
      "${nav[@]}" \
      --output "$out"
  done

echo "Built site/"
