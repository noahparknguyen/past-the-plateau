# Review

The checks to run before a deployment. Fix anything broken first; anything left for later gets written down.

## The pages

- [ ] **Facts:** every technical claim is checked against a primary source, such as the JLS, the JVM specification, a JEP, or the Java SE API docs, and cited in the page's sources.
- [ ] **Order:** every concept is explained in full where it first appears, and no chapter relies on a later one.
- [ ] **Code samples:** every Java sample compiles and runs on Java 25, and prints what the page says it prints.
- [ ] **Writing:** Canadian spelling, and the course's casual, direct tone.
- [ ] **Credits:** anything new is in `RESOURCES.md`.

## The site

Run `pnpm dev`, which builds the site and serves it in the Cloudflare runtime.

- [ ] **Build:** pandoc prints no warnings.
- [ ] **Pages:** every page loads with its fonts and code highlighting, and every link works, sources and chapter links included.
- [ ] **Phone:** pages read well on a narrow screen. Only code blocks scroll sideways.
- [ ] **Keyboard:** every link can be reached, with a visible focus.

## Deploy

- [ ] **Git:** everything is committed and pushed.
- [ ] **Live:** after `pnpm run deploy`, the live site loads. If it's broken, `pnpm exec wrangler rollback` restores the version before it.
- [ ] **Profiles:** if the change is worth mentioning, every place in the portfolio's [update list](https://github.com/noahparknguyen/portfolio/blob/main/docs/UPDATING.md) is updated.
