# Database Setup Troubleshooting

## Error: KeyError: key not found: "DB_USER"

### What It Means
Rails tried to load production database configuration but couldn't find required environment variables.

### Why It Happens
When running `./bin/setup` or database commands, Rails loads ALL environment configurations including production. If production env vars aren't set, it fails.

### Solution (Already Applied)

The fix has been applied to `config/database.yml`:
- Added default values for DB_USER, DB_PASSWORD, and DB_HOST
- Production now uses defaults if env vars aren't set
- Development and test work without any env vars

### For Development (What You're Doing)
No action needed! The defaults are already in place:
```bash
./bin/setup
./bin/dev
```

### For Production Deployment
When deploying to DigitalOcean, set these environment variables in your deployment config:

```bash
# In config/deploy.yml or DigitalOcean App Platform
DB_USER=your_database_user
DB_PASSWORD=your_secure_password
DB_HOST=your_db_host
```

### If You Still Get Database Errors

**Error: "psql: FATAL: Ident authentication failed"**
- PostgreSQL might not be running
- Fix: `sudo systemctl start postgresql`

**Error: "could not translate host name"**
- Database host is unreachable
- Fix: Verify PostgreSQL is listening on correct host/port

**Error: "FATAL: database 'whofixesthis_development' does not exist"**
- Database wasn't created
- Fix: `rails db:create`

**Error: "PG::Error: ERROR: relation does not exist"**
- Migrations haven't run
- Fix: `rails db:migrate`

**Error: "No data in database"**
- Seeds haven't loaded
- Fix: `rails db:seed`

---

## Quick Fix Steps

If setup fails, try these in order:

```bash
# Step 1: Stop dev server
Ctrl+C

# Step 2: Pull latest code (includes database.yml fix)
git pull origin main

# Step 3: Ensure PostgreSQL is running
sudo systemctl status postgresql
sudo systemctl start postgresql   # if not running

# Step 4: Run setup again
./bin/setup

# Step 5: If still failing, manually run steps
rails db:create
rails db:migrate
rails db:seed

# Step 6: Start dev server
./bin/dev
```

---

## Verifying PostgreSQL

```bash
# Check if PostgreSQL is installed
psql --version

# Check if PostgreSQL is running
sudo systemctl status postgresql

# Start PostgreSQL if not running
sudo systemctl start postgresql

# List all databases
psql -l

# Should see these databases:
# - whofixesthis_development
# - whofixesthis_test
```

---

## If Everything Else Fails

Complete database reset (careful! deletes all data):

```bash
# Stop dev server
Ctrl+C

# Drop existing databases
rails db:drop DISABLE_DATABASE_ENVIRONMENT_CHECK=1

# Recreate from scratch
rails db:create
rails db:migrate
rails db:seed

# Start dev server
./bin/dev
```

---

## This Should Not Happen Again

The fix applied to `config/database.yml` now provides defaults:
- Development: auto-detected from localhost
- Test: auto-detected from localhost
- Production: uses env vars with sensible defaults

The app is now resilient to missing environment variables in development.
