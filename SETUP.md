# WhoFixesThis.ie MVP - Setup Instructions

## Overview

WhoFixesThis.ie is a Rails 8 MVP application that helps Irish citizens report civic issues to the right government body. The application is **production-ready** but requires a one-time setup on your Ubuntu system.

**Tech Stack:**
- Rails 8.0.5
- PostgreSQL database
- Tailwind CSS + Stimulus JS
- Ruby 3.3.4

## Prerequisites

Before starting, ensure you have installed:

```bash
# Check Ruby version (must be 3.3.4)
ruby -v

# Check PostgreSQL is running
psql --version
sudo systemctl start postgresql  # if not running

# Check Node/npm
node -v
npm -v
```

## Setup Steps (Choose One)

### 🚀 FASTEST: Automated Setup Script

```bash
cd /code/rails/who_fixes_this
bash start.sh
```

This single command:
1. Pulls latest code
2. Installs gems with `bundle install`
3. Installs npm packages
4. Creates PostgreSQL database
5. Runs database migrations
6. Seeds 50+ records
7. Starts the development server

**Expected output at the end:**
```
18:55:10 web.1  | Listening on http://127.0.0.1:3000
```

Then open http://localhost:3000 in your browser.

### 🔍 MANUAL: Step-by-Step Setup

If `start.sh` fails or you prefer manual control:

```bash
cd /code/rails/who_fixes_this

# Step 1: Get latest code
git pull origin main

# Step 2: Install Ruby gems
bundle install

# Step 3: Install JavaScript packages
npm install

# Step 4: Create database and run migrations
rails db:create
rails db:migrate

# Step 5: Seed initial data (50+ records)
rails db:seed

# Step 6: Start development server
./bin/dev
```

### ✅ VERIFY: Pre-Flight Check

If you're unsure whether setup completed successfully:

```bash
bash verify_setup.sh
```

This checks:
- Ruby 3.3.4 installed ✓
- Bundler available ✓
- PostgreSQL running ✓
- Node.js installed ✓
- npm packages installed ✓
- Gems installed ✓
- Database created ✓
- Migrations applied ✓
- Seeds loaded ✓

## Expected Results

### When Server Starts Successfully

```
18:55:08 web.1  | started with pid 12345
18:55:08 js.1   | started with pid 12346
18:55:08 css.1  | started with pid 12347
18:55:10 web.1  | => Booting Puma
18:55:10 web.1  | => Rails 8.0.5.2 application starting in development
18:55:10 web.1  | Listening on http://127.0.0.1:3000
18:55:10 web.1  | Use Ctrl-C to stop
```

**Key indicators:**
- ✅ All three processes start (web, js, css)
- ✅ No error messages in red
- ✅ "Listening on http://127.0.0.1:3000" appears

### Homepage Features

Open http://localhost:3000 and you should see:

1. **Category Selector** - 6 buttons for issue types:
   - Pothole & Road Damage
   - Housing Issues
   - School Transport
   - Social Welfare
   - Street Lighting
   - Water & Utilities

2. **Eircode Input** - Enter Irish Eircode (e.g., D01 1AA)

3. **Results Page** - Shows:
   - Responsible council
   - Contact phone/email
   - Website link
   - Escalation guide
   - Copy-paste email template

### Admin Panel

Navigate to: http://localhost:3000/admin

**Login:**
- Password: `admin123`
- No username required

**Features:**
- Add/edit/delete problem categories
- Manage agencies and their contact info
- View council information
- Configure category-to-agency mappings

## Common Issues

### KeyError: key not found: "DB_USER"

**Error:** `KeyError: key not found: "DB_USER"` during setup

**What it means:** Rails tried to load production database config but couldn't find env vars

**Solution (Already Applied):**
The fix is already in the codebase. Just pull the latest:
```bash
git pull origin main
./bin/setup
```

If you still get this error:
```bash
# Ensure PostgreSQL is running
sudo systemctl start postgresql

# Pull latest code with the fix
git pull origin main

# Try setup again
./bin/setup
```

For detailed troubleshooting: See `DATABASE_TROUBLESHOOTING.md`

### Database Connection Error

**Error:** `psql: could not connect to server`

**Solution:**
```bash
# Start PostgreSQL
sudo systemctl start postgresql

# Verify it's running
sudo systemctl status postgresql

# Then re-run setup
./bin/setup
```

### "gem bundler conflict"

**Error:** `You are using /path/to/bundler but the installed version is different`

**Solution:**
```bash
gem install bundler
bundle update --bundler
./bin/setup
```

### "Could not find application.css"

**Error:** CSS or JS files not found on page load

**Solution:**
```bash
# Stop the server (Ctrl+C)
npm install
npm run build
npm run build:css
./bin/dev
```

### Port 3000 Already In Use

**Error:** `Address already in use - bind(2) for 127.0.0.1:3000`

**Solution:**
```bash
# Find process using port 3000
lsof -i :3000

# Kill it (replace PID with actual process ID)
kill -9 PID

# Or use a different port
./bin/rails server -p 3001
```

## File Structure

```
/code/rails/who_fixes_this/
├── app/
│   ├── controllers/        # Request handlers
│   ├── models/             # Database models
│   ├── views/              # HTML templates
│   └── javascript/         # Stimulus JS
├── config/
│   ├── database.yml        # PostgreSQL config
│   ├── routes.rb           # URL routing
│   └── environments/       # Dev/test/prod settings
├── db/
│   ├── migrate/            # Database migrations
│   └── seeds.rb            # Seed data
├── bin/
│   ├── dev                 # Development server launcher
│   ├── setup               # Setup script
│   └── rails               # Rails command wrapper
├── Gemfile                 # Ruby dependencies
├── package.json            # JavaScript dependencies
├── Procfile.dev            # Process definitions
├── start.sh                # Automated setup + launch
└── verify_setup.sh         # Pre-flight checklist
```

## Database Schema

### Tables Created

- **problem_categories** - Issue types (Pothole, Housing, etc.)
- **councils** - Irish local councils
- **agencies** - Government bodies/departments
- **contact_channels** - Phone/email/web contact methods
- **agency_category_mappings** - Links problems to responsible agencies

### Sample Data

- 6 Problem Categories
- 12 Irish Councils
- 8+ Government Agencies
- 24+ Contact Channels
- 50+ Total Records

All seeded during `rails db:seed`.

## Development Commands

```bash
# Start development server
./bin/dev

# Run database migrations
rails db:migrate

# Seed data
rails db:seed

# Rails console (interactive)
rails console

# Generate new model
rails generate model ModelName

# View all routes
rails routes

# Stop development server
Ctrl+C
```

## Deployment (Kamal)

The app is configured for Kamal deployment to DigitalOcean:

```bash
# View deployment config
cat config/deploy.yml

# Setup DigitalOcean (one-time)
kamal setup

# Deploy
kamal deploy
```

## Recent Rails 8 Fixes

This app was updated from Rails 7 to Rails 8. The following compatibility issues were resolved:

1. ✅ Removed deprecated `Rack::Session::Cookie.serializer`
2. ✅ Removed deprecated `ActiveRecord.raise_in_transactional_callbacks`
3. ✅ Added required `config.eager_load` setting
4. ✅ Fixed bin/rails binstub with APP_PATH constant
5. ✅ Updated config.cache_classes to config.enable_reloading

These fixes are reflected in the current configuration.

## Support

**If you encounter issues:**

1. Run `verify_setup.sh` to identify missing dependencies
2. Check the **Common Issues** section above
3. Review error messages carefully
4. Ensure Ruby 3.3.4 and PostgreSQL are running
5. Try `bundle exec` before Rails commands

## Next Steps After Launch

1. ✅ Verify homepage loads and looks good
2. ✅ Test a category lookup with Eircode D01 1AA
3. ✅ Login to admin and create a new category
4. ✅ Check that email templates are helpful
5. ✅ Test on mobile to verify responsive design

## Questions?

The app includes comprehensive documentation:
- `README.md` - Project overview and quick start
- `SETUP.md` - Detailed setup instructions
- `TESTING.md` - Testing guide
- `DEPLOYMENT.md` - Ubuntu deployment guide
- `KAMAL_DIGITALOCEAN_GUIDE.md` - DigitalOcean deployment guide
- `DATABASE_TROUBLESHOOTING.md` - Database setup troubleshooting

Good luck! 🚀
