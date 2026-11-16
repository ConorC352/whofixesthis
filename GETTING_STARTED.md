# WhoFixesThis MVP - Getting Started Guide

## Quick Start (Ubuntu/Linux)

### Option 1: Automated Setup & Launch (Recommended)

```bash
cd /code/rails/who_fixes_this && bash start.sh
```

This runs all setup steps automatically, then starts the dev server.

### Option 2: Manual Steps

```bash
cd /code/rails/who_fixes_this
git pull origin main
./bin/setup
./bin/dev
```

Then open: http://localhost:3000

### Option 3: Verify Setup Before Starting

```bash
cd /code/rails/who_fixes_this
bash verify_setup.sh
```

This checks all prerequisites without making changes. Run before `./bin/dev` if unsure.

## What Should Happen

When you run `./bin/dev`, you should see:

```
18:55:08 web.1  | started with pid XXXXX
18:55:08 js.1   | started with pid XXXXX
18:55:08 css.1  | started with pid XXXXX
...
18:55:10 web.1  | => Booting Puma
18:55:10 web.1  | => Rails 8.0.5.2 application starting in development
18:55:10 web.1  | => Run `bin/rails server --help` for more startup options
18:55:10 web.1  | Puma starting in single mode...
18:55:10 web.1  | * Version 6.x.x (ruby x.x.x), codename: "The Eagle Has Landed"
18:55:10 web.1  | * Min threads: 5, max threads: 5
18:55:10 web.1  | * Environment: development
18:55:10 web.1  | * PID: XXXXX
18:55:10 web.1  | * Listening on http://127.0.0.1:3000
18:55:10 web.1  | Use Ctrl-C to stop
```

**Key indicators of success:**
- ✅ `Listening on http://127.0.0.1:3000`
- ✅ No error messages in the web.1 output
- ✅ CSS and JS bundlers complete without errors

## Troubleshooting

### "Could not read package.json"
This was already fixed when you ran `./bin/setup` previously.

### "Bundler is using a binstub that was created for a different gem"
**FIXED** - Latest code has updated `bin/rails` with APP_PATH constant.

### "undefined method `raise_in_transactional_callbacks='"
**FIXED** - Latest code removes this deprecated Rails 5 setting.

### "config.eager_load is set to nil"
**FIXED** - Latest code sets `config.eager_load = false` in development.

## Testing the App

Once server is running, open http://localhost:3000 in your browser.

### Homepage
- Should see 6 category buttons: Pothole, Housing, School Transport, Social Welfare, Streetlight, Water/Utilities
- Clean Tailwind CSS styling
- Responsive on mobile

### Try a Lookup
1. Click "Pothole"
2. Enter Eircode: `D01 1AA` (Dublin)
3. Click "Find My Council"
4. Should see Dublin City Council with contact info

### Admin Panel
1. Navigate to http://localhost:3000/admin
2. Login with password: `admin123`
3. Can add/edit/delete problem categories

## Recent Fixes Applied

**Commit 1: bin/rails APP_PATH**
- Added `APP_PATH = File.expand_path("../config/environment", __dir__)` to bin/rails

**Commit 2: Rails 8 Configuration**
- Removed deprecated `ActiveRecord.raise_in_transactional_callbacks` from initializer
- Added `config.eager_load = false` to development.rb
- Removed deprecated config from development.rb

## Database Status

Database was created and seeded during `./bin/setup`:
- 6 Problem Categories
- 12 Irish Local Councils
- 8+ Government Agencies
- 24+ Contact Channels
- 50+ total records

All data is in PostgreSQL (`whofixesthis_development` database).

## Need Help?

If you encounter an error:
1. Take note of the exact error message
2. Share the output with the full traceback
3. Check if it matches any in the Troubleshooting section above

## Next Steps After Server Starts

1. ✅ Verify homepage loads
2. ✅ Test Eircode lookup (D01, V94, H91, etc.)
3. ✅ Check admin login works
4. ✅ Test category creation/deletion
5. ✅ Run automated tests: `bash verify.sh`
