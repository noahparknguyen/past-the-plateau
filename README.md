# Past the Plateau

A beginner-friendly course for Java, written as a website. Read it at **[past-the-plateau.noahpn.dev](https://past-the-plateau.noahpn.dev)**.

The course is in progress. Chapters are added as they are written.

## How it works

Each page is a Markdown file in `content/`. Pandoc turns each one into an HTML page with one shared template, `template.html`. Two Lua filters run on every page: `links.lua` points links between pages at the built `.html` files, and `footnotes.lua` writes the footnotes so that screen readers announce them clearly. Cloudflare Workers serves the built pages as static files. The site has no JavaScript.

## Writing a page

- The `title:` in a page's front matter becomes its heading, so a page has no `#` heading of its own. An optional `description:` is shown in search results and shared links.
- Chapters are `content/chapter-0.md`, `content/chapter-1.md`, and so on. Each chapter links to the chapters numbered before and after it. `content/index.md` is the table of contents.
- Links between pages point at the Markdown file, such as `[Chapter 1](chapter-1.md)`.
- Sources are footnotes, under a closing `## Sources` heading.
- Callouts use one of the five GitHub types: `> [!note]`, `tip`, `important`, `warning`, or `caution`.
- `content/404.md` is shown at any address without a page, so its links start at the root, such as `/index.html`.

## Building

| Command           | Result                                                                             |
| ----------------- | ---------------------------------------------------------------------------------- |
| `pnpm build`      | Builds the site in `site/`.                                                        |
| `pnpm dev`        | Builds the site and serves it at `http://localhost:8787`, in Cloudflare's runtime. |
| `pnpm run deploy` | Builds the site and publishes it to Cloudflare.                                    |

The build needs [pandoc](https://pandoc.org/installing.html), and `pnpm install` installs Wrangler. The site is built locally, because Cloudflare's build image has no pandoc.

## Credits

Every resource used in this project is listed in [RESOURCES.md](RESOURCES.md).

Oracle, Java, MySQL, and NetSuite are registered trademarks of Oracle and/or its affiliates. Other names may be trademarks of their respective owners.
