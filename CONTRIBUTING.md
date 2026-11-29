# Contributing

Thanks for helping improve WhoFixesThis.ie.

## Before opening a pull request

- Run `bin/rails test`.
- Keep changes small and explain why they are needed.
- For contact data changes, include an official source URL and check that the link works.
- Do not add production data, credentials, Eircode values, IP addresses or logs.
- The site is deliberately low-friction. If a change adds a question or a click, explain why.

## Local setup

```bash
bundle install
npm install
bin/rails db:prepare
bin/rails db:seed
./bin/dev
```

Copy `.env.example` to `.env.local` if you need to override anything. Local development uses a demo admin password when `ADMIN_PASSWORD` is unset. Set a strong value in any shared environment.

## Data notes

- Lookup records are anonymous: category, county and timestamp only.
- National-only categories skip the location step. If a location is already present, it is used only for anonymous county stats.
- `Lookup::NATIONAL_COUNTY` keeps national-only lookups out of the county selector and county map.
- Agency `website` is the public contact route. `source_url` is the official evidence link used by admins.

## Commit messages

Plain messages are fine. Prefer things like `fix county trend selector` or `add agency search` over long descriptions.
