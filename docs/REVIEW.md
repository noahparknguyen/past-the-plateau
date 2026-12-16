# Review

The checks to run before a deployment.

A large deployment adds a chapter, or changes the template, the styles, or the build, and needs all four stages. A small one, such as an edit to a chapter, needs stages 2 and 4.

List the findings before fixing any of them, in this order:

1. **Broken:** something does not work, is inaccessible, is unsafe, or is wrong.
2. **Weak:** it works, but could fail or confuse someone.
3. **Polish:** everything else.

Fix every finding before deploying, polish included. One that cannot be fixed is written down with the reason.

## 1. Read the pages and code

- [ ] **Facts:** every technical claim is checked against a primary source, such as the JLS, the JVM specification, a JEP, or the Java SE API docs, and cited in the page's sources.
- [ ] **Order:** every concept is explained in full where it first appears, and no chapter relies on a later one.
- [ ] **Code samples:** every Java sample compiles and runs on Java 25, and prints what the page says it prints.
- [ ] **Writing:** Canadian spelling, and the course's casual, direct tone.
- [ ] **Code:** no logic errors in `build.sh`, the Lua filters, or the template.
- [ ] **Clean-up:** no unused code or files, and no unneeded comments. Formatting is each tool's default.
- [ ] **Docs:** the README and every file in `docs/` match the site.
- [ ] **Credits:** every font, tool, and inspiration is in `RESOURCES.md`.
- [ ] **Private information:** no secrets or personal details in the files, or in the commits to be pushed.

## 2. Run the automated checks

- [ ] **Build:** `./build.sh` runs with no warnings from pandoc.
- [ ] **Dependencies:** `pnpm audit` reports nothing.
- [ ] **HTML:** every page in `site/` passes the [Nu HTML Checker](https://validator.w3.org/nu/).
- [ ] **Links:** every link leads somewhere, including each page's sources and each chapter's previous and next links.

## 3. Use the site

- [ ] **Sizes:** every page works at 320, 375, 768, 1024, 1280, and 1920 pixels wide. Only code blocks scroll sideways.
- [ ] **Layout shift:** nothing moves as a page loads.
- [ ] **Keyboard:** a skip link leads past the header, and every link can be reached, in a sensible order, with a visible focus.
- [ ] **Screen readers:** headings, landmarks, chapter links, footnotes, and callouts make sense on their own.
- [ ] **Vision:** contrast, the code highlighting included, 400% zoom, and forced colours.
- [ ] **Touch:** targets are [at least 24 by 24 pixels](https://www.w3.org/WAI/WCAG22/Understanding/target-size-minimum.html), or spaced apart.
- [ ] **Browsers:** Firefox, Edge, and a phone.

The W3C's [easy checks](https://www.w3.org/WAI/test-evaluate/easy-checks/) explain the accessibility checks.

## 4. Deploy

Test the built site, with `pnpm dev`, which builds it and serves it in the Cloudflare runtime.

- [ ] **Pages:** every page loads, with its fonts and code highlighting.
- [ ] **Not found:** an unknown address returns the 404 page, with a 404 status.
- [ ] **Console:** the browser console shows no errors.
- [ ] **Sharing:** each page has the right title, description, canonical link, and share image.
- [ ] **Git:** everything is committed and pushed.

Then run `pnpm run deploy`, and check the live site:

- [ ] **Pages:** the same checks as above, on the live address.
- [ ] **Headers:** the [HTTP Observatory](https://developer.mozilla.org/en-US/observatory) grades the site A+.
- [ ] **Profiles:** if the change is worth mentioning, every place in the portfolio's [update list](https://github.com/noahparknguyen/portfolio/blob/main/docs/UPDATING.md) is updated.

If the live site is broken, `pnpm exec wrangler rollback` restores the version before it ([rollbacks](https://developers.cloudflare.com/workers/versions-and-deployments/rollbacks/)).
