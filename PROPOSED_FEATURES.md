# Ideas for later

A short list of things that could make the site easier to use. The main rule stays the same: do not add steps between a person and the right contact.

## Worth considering

- Show “last checked” dates on contact links where the data is reliable.
- Let people say whether a contact worked, and feed negative replies into the admin review queue.
- Improve contact actions on mobile: copy, call and email buttons.
- Add privacy-friendly usage details so we can see which searches lead nowhere.
- Build category and county pages only where there is useful local information.
- Add direct council reporting links where public portals exist.
- Publish more open data for councils and researchers. See the notes below.
- Add Irish-language labels, properly reviewed rather than token translation.
- Add uptime monitoring, backups and error alerts.

### Open data for councils and researchers

Publish a small, documented set of downloads from the public data already on the site. The aim is to help councils see recurring local problems and give researchers a stable dataset to study patterns, without adding any steps for people looking for the right contact.

Initial datasets:

- `lookups_by_category_county_month.csv`: anonymous lookup counts by category, county and month.
- `contact_coverage.csv`: agency, category and county coverage, including which public links were checked recently.
- `contact_gaps.csv`: categories and counties where no agency is mapped yet.
- `agencies.csv`: public agency names, areas and contact links already shown on the site.

Rules:

- Aggregate only: no Eircode, street, IP address, user agent, free text or contact report content.
- Suppress small counts, for example any cell below five.
- Use the same national/county rules as the site, and document how `National` records are handled.
- Publish as CSV with a short README, a stable URL and a clear open licence such as CC BY 4.0.
- Generate files with a scheduled task from the database, then review changes before publishing.

Success looks like councils using the data to prioritise fixes, researchers citing a stable dataset, and fewer “no clear contact” searches over time. Do not add accounts, forms or new steps to the main journey.

## Parked

- External change-detection services. The internal link checker and admin review workflow cover this for now.

## Operational notes

- Homepage indexing in Search Console is still pending.
- McAfee WebAdvisor categorisation review is pending after submission; it usually takes 3–5 working days.
- Watch for stale `/report/new?page_path=...` results after the noindex change.
