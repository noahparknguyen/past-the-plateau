# Resources

Every resource used in the development of this project.

## Building

- **[Pandoc User's Guide](https://pandoc.org/MANUAL.html)**. Converting Markdown to HTML, the template, and the code highlighting.
- **[Pandoc Lua filters](https://pandoc.org/lua-filters.html)**. The filters for links between pages and for footnotes.
- **[Static assets](https://developers.cloudflare.com/workers/static-assets/)**, **[HTML handling](https://developers.cloudflare.com/workers/static-assets/routing/advanced/html-handling/)**, and **[Redirects](https://developers.cloudflare.com/workers/static-assets/redirects/)** from the Cloudflare docs. Serving the pages at their `.html` addresses, and sending `/` to `/index.html`.
- **[Build image](https://developers.cloudflare.com/workers/ci-cd/builds/build-image/)** from the Cloudflare docs. Why the site is built locally: the image has no pandoc.

## Design

- **[Line length](https://practicaltypography.com/line-length.html)** from Butterick's Practical Typography. The width of the text column.
- **[Modern Font Stacks](https://modernfontstacks.com)**. The fallback fonts.

## Credits

Everyone whose work appears on the site or shaped it.

### Assets

- **[Atkinson Hyperlegible Next](https://github.com/googlefonts/atkinson-hyperlegible-next)** and **[Atkinson Hyperlegible Mono](https://github.com/googlefonts/atkinson-hyperlegible-next-mono)** by the [Braille Institute](https://www.brailleinstitute.org/freefont/) ([SIL OFL 1.1](https://openfontlicense.org)). The text and code fonts, self-hosted from [Fontsource](https://fontsource.org/fonts/atkinson-hyperlegible-next).
- **[a11y-syntax-highlighting](https://github.com/ericwbailey/a11y-syntax-highlighting)** by Eric Bailey ([MIT](https://github.com/ericwbailey/a11y-syntax-highlighting/blob/main/LICENSE)). The code highlighting colours, from its a11y-light and a11y-dark themes.

### Fixes

- **[aria-label](https://developer.mozilla.org/en-US/docs/Web/Accessibility/ARIA/Reference/Attributes/aria-label)** on MDN and **[DPUB-ARIA 1.1](https://www.w3.org/TR/dpub-aria-1.1/)** from the W3C. Footnote links that screen readers announce as sources, with the roles for notes and links back.
- **[How-to: Hide content](https://www.a11yproject.com/posts/how-to-hide-content/)** from The A11Y Project. Text for screen readers only, on the chapter links.
- **[Bypass Blocks](https://www.w3.org/WAI/WCAG22/Understanding/bypass-blocks.html)** from WCAG 2.2. Why the landmarks and headings let readers skip the header, without a skip link.
- **[font-display](https://developer.mozilla.org/en-US/docs/Web/CSS/Reference/At-rules/@font-face/font-display)** and **[preload](https://developer.mozilla.org/en-US/docs/Web/HTML/Reference/Attributes/rel/preload)** on MDN, and **[Optimize Cumulative Layout Shift](https://web.dev/articles/optimize-cls)** on web.dev. Loading the fonts without moving the text.
- **[Headers](https://developers.cloudflare.com/workers/static-assets/headers/)**, **[JavaScript Detections](https://developers.cloudflare.com/cloudflare-challenges/challenge-types/javascript-detections/)**, and **[Content compression](https://developers.cloudflare.com/speed/optimization/content/compression/)** from the Cloudflare docs. The `_headers` file, and why `no-transform` keeps Cloudflare's bot detection script off the pages but stays off the stylesheet.
- **[Custom 404 pages](https://developers.cloudflare.com/workers/static-assets/routing/static-site-generation/#custom-404-pages)** from the Cloudflare docs. The 404 page.
- **[The Open Graph protocol](https://ogp.me/)**. The tags for shared links.

### Tools

- **[Pandoc](https://pandoc.org)**. Builds the pages.
- **[Obsidian](https://obsidian.md)**. Drafting and spellchecking the pages.
- **[Prettier](https://prettier.io)**. Formats the template, stylesheet, and docs.
- **[Zed](https://zed.dev)**. The editor.
- **[Firefox](https://www.firefox.com)** and **[Playwright](https://playwright.dev)**. Testing the site.
