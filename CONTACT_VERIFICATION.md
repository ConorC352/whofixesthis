# Contact Verification and Link Checks

This guide explains the two admin concepts used to keep agency contact details reliable.

## 1. “Needs checking”

“Needs checking” is about **how recently the agency record was reviewed by a human**.

An agency needs checking when `last_verified_at` is either:

- blank, or
- older than `Agency::VERIFICATION_STALE_AFTER` (currently 6 months).

Relevant code:

- `app/models/agency.rb` — `needs_verification` scope, `needs_verification?`, `verification_label`
- `app/controllers/admin/dashboard_controller.rb` — dashboard count/list
- `app/views/admin/dashboard/index.html.erb` — “Contacts needing verification” panel
- `app/controllers/admin/agencies_controller.rb` — `?needs_verification=1` filter
- `app/views/admin/agencies/index.html.erb` — “Only needs checking” filter

This flag does **not** mean the link is broken. It means the whole contact record should be reviewed.

## 2. “Only link issues”

“Only link issues” is about **automated URL checks**.

An agency has a link issue when `link_status` is one of:

- `broken` — HTTP 4xx/5xx or invalid URL
- `redirected` — redirects to a different site
- `error` — timeout, connection failure, SSL failure, etc.

Relevant code:

- `app/models/agency.rb` — `LINK_STATUSES_NEEDING_ATTENTION`, `links_needing_attention` scope
- `app/views/admin/dashboard/index.html.erb` — “Links needing attention” panel
- `app/controllers/admin/agencies_controller.rb` — `?link_issue=1` filter
- `app/views/admin/agencies/index.html.erb` — “Only link issues” filter and Links column
- `app/controllers/admin/agencies_controller.rb` — `toggle_link_ignore` action

`ok` means the checked URLs responded successfully. A blank `link_status` means no check has run or there were no URLs to check.

If a warning is a false positive — for example, a council site blocks automated requests with HTTP 403 — click **Ignore warning** in admin. That sets `link_ignored_at`. Future checks still update `link_status` and `link_error`, but ignored agencies are excluded from the dashboard and `?link_issue=1`. Use **Unignore** to make the warning active again.

## What gets checked

`AgencyLinkCheckRunner` checks only these fields when present:

1. `website`
2. `source_url`

It skips blank values. It does not check email, phone, X, or Bluesky links.

`AgencyLinkChecker` behaviour:

- tries `HEAD` first;
- falls back to `GET` if the server returns 405 or 501;
- follows up to 3 redirects;
- accepts same-site redirects, including `www` vs non-`www`;
- flags redirects to a different host;
- flags 4xx/5xx responses as broken;
- flags timeouts/connection/SSL errors as errors.

## Running the check

Locally, this hits real external websites:

```bash
bin/rails links:check
```

It prints a summary such as:

```text
Checked 24 agencies; 2 need attention.
```

The rake task is defined in `lib/tasks/link_checks.rake` and calls `AgencyLinkCheckRunner`.

## Admin workflow

1. Open the admin dashboard.
2. Use either:
   - “Contacts needing verification” for stale/unverified records; or
   - “Links needing attention” for automated URL failures.
3. Click the agency name to edit it.
4. If a `source_url` exists, open “Source” and confirm the current details.
5. Update the website/source URL and other contact details if needed.
6. Set “Last verified” to today.
7. Save.
8. Re-run `bin/rails links:check` after changing a URL.
9. If the failure is a confirmed false positive, click **Ignore warning** rather than leaving it in the active list.

Do not mark an agency verified just because the automated link check passed. The link check only confirms the URL responds; it does not confirm that the details are correct.

## AI suggestions

AI could be used later to suggest a replacement URL from the source page, but it should remain a suggestion requiring admin review. Automatic replacement is not recommended because pages can be JavaScript-heavy, ambiguous, or wrong.

## Automated tests

```bash
bin/rails test
```

The automated tests use fake HTTP responses, so the suite does not call live websites.

Relevant tests:

- `test/services/agency_link_checker_test.rb`
- `test/services/agency_link_check_runner_test.rb`
- `test/controllers/admin/dashboard_controller_test.rb`
- `test/controllers/admin/agencies_controller_test.rb`

## Changing the rules

- Change the 6-month stale period in `Agency::VERIFICATION_STALE_AFTER`.
- Change which statuses count as problems in `Agency::LINK_STATUSES_NEEDING_ATTENTION`.
- Change timeout, redirect, or HTTP behaviour in `app/services/agency_link_checker.rb`.
- Change which fields are checked in `AgencyLinkCheckRunner::FIELDS`.
- Change the admin layout in the admin dashboard and agencies views.

## Deployment note

The link-check fields were added by migration `20261125000001_add_link_check_fields_to_agencies.rb`. Production needs `rails db:migrate` before `links:check` is run.

A weekly cron job can be added later. It has not been scheduled yet.
