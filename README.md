# WhoFixesThis.ie

A small Rails app that helps people in Ireland find the right council department or national agency to report a local issue.

Live site: https://www.whofixesthis.ie/

It is free and non-profit. This repo contains the app code and sample data only. No production database, logs, credentials or personal data are included.

## What it does

- Guides a user through choosing an issue and shows the relevant council or national agency contacts.
- Stores phone, email, website and social links for councils and agencies.
- Builds a draft email when a category has an email contact.
- Records anonymous lookup counts by category and county only; no Eircode or personal detail is stored.
- Runs weekly checks on tracked contact URLs and shows failures in the admin area.
- Provides admin screens for agencies, categories, councils, category mappings and link warnings.

National-only categories skip the location step. If a location is already present in the URL, it is used only to record an anonymous lookup at county level.

## Stack

- Rails 8
- Ruby 3.3.x
- PostgreSQL
- Tailwind CSS
- esbuild
- Turbo and Stimulus

## Run locally

You need Ruby 3.3.4 or another Ruby 3.3.x patch release, Node.js 18+, npm and PostgreSQL.

```bash
bundle install
npm install
bin/rails db:prepare
bin/rails db:seed
./bin/dev
```

Then open http://localhost:3000.

If you prefer the setup script:

```bash
./bin/setup
```

Copy `.env.example` to `.env.local` if you need to override anything. Local development uses a demo admin password if `ADMIN_PASSWORD` is unset. Set a strong value in any shared or production environment.

Admin login: http://localhost:3000/admin/login

## Tests

```bash
bin/rails test
```

The test suite covers the guided flow, national-only categories, stats, admin agency search, contact reports and link checking.

## Link checks

Check all tracked agency links manually with:

```bash
RAILS_ENV=production bin/rails links:check
```

In production this runs weekly from cron. Results and ignored issues are visible in the admin area.

## Project layout

- `app/controllers/problems_controller.rb`: public guided flow and results
- `app/controllers/stats_controller.rb`: national and county lookup stats
- `app/models/agency.rb`: agencies, national flag, verification and search
- `app/models/problem_category.rb`: issue categories and national-only logic
- `app/models/lookup.rb`: anonymous lookup records
- `app/views/problems/`: guided flow and contact result pages
- `app/views/stats/`: Issue Trends pages
- `app/javascript/controllers/`: Stimulus controllers
- `lib/tasks/link_checks.rake`: weekly link check task
- `db/seeds.rb`: sample councils, categories and agencies
- `test/`: controller, model, service and SEO tests

## Deployment notes

More detail is in the repo:

- `DEPLOYMENT.md`
- `CONTACT_VERIFICATION.md`
- `PROPOSED_FEATURES.md`

## Contributing

Contributions are welcome. See [CONTRIBUTING.md](CONTRIBUTING.md) for setup and pull request notes. Keep changes small, run the tests, and include an official source URL when changing contact details.

## Security

Please do not open a public issue for security problems. See `SECURITY.md`.

## Licence

MIT. See `LICENSE`.
