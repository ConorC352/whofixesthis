# Proposed Features

Living list of feature ideas discussed for WhoFixesThis.ie. Update statuses as ideas are implemented, parked, or rejected.

Last updated: 2026-11-27

## Implemented

- [x] **Guided finder as the homepage** — two-step flow: choose a match, then narrow by Eircode or county. `/find` redirects to `/` while preserving query strings.
- [x] **Simpler guided-flow copy** — “Two quick steps” wording, no hero, privacy reassurance moved out of the flow.
- [x] **Compact responsive navbar** — smaller mobile wordmark, **Browse** / **Trends** labels on mobile, contextual **Guided finder** link on `/browse`.
- [x] **Stats CTA to browse** — county map CTA sends users to `/browse` with the selected county preserved.
- [x] **Stats ranking and ordering** — nationwide leaderboard, county map, trends chart; county selector and chart labels ordered by lookups.
- [x] **SEO basics** — sitemap, robots, canonical/OG/Twitter metadata, social preview image, Search Console verification tag.
- [x] **Report form de-indexed** — `noindex, nofollow` on `/report/new`, `nofollow` on footer link, `page_path` query strings stripped.
- [x] **Privacy page** — `/privacy` page, footer link, sitemap entry.
- [x] **Contact verification workflow** — “Needs checking” and “Only link issues” admin filters, ignore/unignore controls, weekly cron, `CONTACT_VERIFICATION.md`.
- [x] **Directory listing** — submitted with `owner: ["Conor Curran"]`; repository field omitted because the repo is private.

## Proposed / Not Implemented

### Recommended earlier in the session

- [x] **Formal privacy/cookies page linked in footer** — now implemented as `/privacy`.
- [ ] **Accessibility pass** — focus states, keyboard navigation, contrast, and screen-reader labels.
- [ ] **“Did this contact work?” thumb feedback** — feed responses into the existing needs-checking queue.
- [ ] **Contact action improvements** — copy-to-clipboard, tap-to-call, and tap-to-email on contact channels.
- [ ] **Privacy-friendly analytics** — understand real queries and drop-off without invasive tracking.
- [ ] **Category and county guide pages** — e.g. “How to report a pothole in Dublin”, careful to avoid thin duplicate pages.
- [ ] **Show “last verified” dates** — use existing link-checker data on contact links.
- [ ] **Backups, uptime monitoring, and error alerting**.
- [ ] **Rate limiting on public forms**.
- [ ] **Direct council reporting links** where public portals exist.
- [ ] **Anonymous data export / open data view** for councils and researchers.
- [ ] **Optional Irish-language labels**.

Original top three: privacy page, feedback loop, and category/county guide pages.

### Broader priority list from earlier discussion

- [ ] **Reporting flow** — simpler “where + what” entry, guided categories, photo upload, clear confirmation/reference, and “what happens next”.
- [ ] **Trust** — show which agency owns each issue, when the contact was last verified, source links, and a simple report-status timeline.
- [ ] **Findability** — better county/category landing pages, SEO titles/descriptions, internal links, and structured data.
- [ ] **Admin triage** — duplicate detection, report queue, filters by county/category/status, audit log, and bulk actions.
- [ ] **Contact quality refinements** — ignore reasons, “reviewed by” info, and expiry reminders for ignored false positives.
- [ ] **Accessibility/mobile** — plain language, larger tap targets, keyboard navigation, contrast checks, and screen-reader testing.
- [ ] **Performance** — cache stats pages, add DB indexes for common filters, compress images, and serve assets via CDN/cache headers.
- [ ] **Privacy/safety** — rate limits, spam moderation, and warnings not to submit personal data in public reports.
- [ ] **Measurement** — lightweight analytics plus funnel events: search → category → county → agency → external link/report submitted.
- [ ] **Ecosystem** — directory PR, then consider an open data/API page and agency email alerts.

Original focus: **reporting flow, trust, and findability**; admin/link tooling was already in decent shape.

### AI-assisted contact repair

- [ ] **AI-assisted replacement link suggestions** — may suggest replacement links for broken contact URLs, but must be review-only and never auto-applied.

## Rejected / Parked

- [ ] **changedetector.io** — rejected; keep using the internal link checker and admin review workflow.

## Operational Follow-ups

- [ ] **Homepage indexing** — `/browse`, `/stats`, and `/about` are indexed; homepage still pending in Search Console.
- [ ] **Bad Google result cleanup** — `/report/new?page_path=%2Fabout` was de-indexed and a temporary removal was requested; monitor until it drops.
