# LicketySync — site

The documentation site, built with Zola and published with GitHub Pages at
https://licketysync.com. The site is HTTPS-only: Pages enforces HTTPS, the
build uses an https:// base URL, and the page check fails on any plain-HTTP URL
except an XML namespace name, within the limits listed beside it. Rules from
the plan: no ads, no registration, no analytics, no cookies, no third-party
scripts or fonts; every page works without JavaScript. The page check, in
`.github/workflows/pages.yml`, greps the pages after each build and also fails
on a `<script` tag, an `on…=` event handler, a `javascript:` attribute value,
or an off-site URL in `src` or `srcset`, in a stylesheet, icon, preload,
prefetch, preconnect or manifest `<link>`, or in a CSS `url()` or `@import`. It
catches accidents, not every way a page can load something. A second check
fails on a table that is not in a `table_box` (`templates/components.html`), so
that a wide table scrolls in its own box and never makes a phone's page scroll.
The page behind join links is *not* here; it is published from the `web`
repository at https://licketysync.app.

The site is LicketySync's manual. Its pages and their reading order, the tone
guide, the truth rule, the illustrations each page needs and the building
blocks for authors are in [`PLAN.md`](PLAN.md). The theme is in `templates/`
and `static/style.css`, with system fonts, a light and a dark theme, and no
JavaScript. MPL-2.0 for the site's code; CC BY 4.0 for its prose and its
illustrations (the SVGs in `static/images/`). The logo and `favicon.svg` are
not illustrations and stay under MPL-2.0, like the templates.

Build locally with Zola 0.23.6, the version the workflow pins: `zola serve`.
