# Deployment notes

The live site runs on a small Ubuntu server. Nginx terminates HTTPS and forwards to Puma. PostgreSQL stores agency and category data plus anonymous lookup counts. The app lives in `/var/www/whofixesthis` and is owned by the `deploy` user.

This is a record of the current setup, not a full provisioning guide.

## Runtime

- Ruby 3.3.4
- Node.js 20
- PostgreSQL
- systemd service: `whofixesthis`
- HTTPS via Certbot for `whofixesthis.ie` and `www.whofixesthis.ie`

Production secrets live in `/etc/whofixesthis.env`:

- `RAILS_ENV`
- `RAILS_MASTER_KEY`
- `SECRET_KEY_BASE`
- `DATABASE_URL`
- `ADMIN_PASSWORD`
- `HONEYBADGER_API_KEY` (error alerts; omit to disable reporting)

That file is never committed.

## Deploy

Pull `main`, hand ownership back to `deploy`, then restart the service:

```bash
cd /var/www/whofixesthis
git fetch origin
git reset --hard origin/main
chown -R deploy:deploy /var/www/whofixesthis
systemctl restart whofixesthis
systemctl is-active whofixesthis
```

Root does the pull. The app itself runs as `deploy`.

## Gems and assets

If `Gemfile.lock` changed since the last deploy, install the locked gems first:

```bash
cd /var/www/whofixesthis
bundle install
```

Rebuild assets only when JavaScript or CSS changed. Source the production env before precompiling:

```bash
cd /var/www/whofixesthis
set -a && . /etc/whofixesthis.env && set +a
npm ci
npm run build
npm run build:css
RAILS_ENV=production bundle exec rails assets:precompile
```

Run the gem and asset commands as `deploy`. Normal deploys do not need these steps.

## Migrations

Run migrations separately when a deploy adds a migration:

```bash
cd /var/www/whofixesthis
set -a && . /etc/whofixesthis.env && set +a
RAILS_ENV=production bundle exec rails db:migrate
```

## Link checks

Contact links are checked weekly from the `deploy` crontab:

```cron
0 7 * * 1 HOME=/home/deploy flock -n /tmp/whofixesthis-link-check.lock /bin/bash -lc 'cd /var/www/whofixesthis && set -a && . /etc/whofixesthis.env && set +a && RAILS_ENV=production bundle exec rails links:check >> log/link_checks.log 2>&1'
```

A manual run can be useful after changing a URL:

```bash
RAILS_ENV=production bundle exec rails links:check
```

Results and ignored warnings are visible in the admin area. See `CONTACT_VERIFICATION.md`.

## Checks after deploy

```bash
systemctl is-active whofixesthis
curl -I https://whofixesthis.ie
git rev-parse --short HEAD
```

## Logs and backups

```bash
journalctl -u whofixesthis -f
tail -f /var/www/whofixesthis/log/link_checks.log
```

Database backups are taken with `pg_dump` and stored outside the app directory. Verify backups before changing schema or bulk-editing contact data.
