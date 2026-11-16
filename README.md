# WhoFixesThis.ie

A Rails 8 MVP application for helping Irish citizens find the right agency or council to report public issues.

## ⚠️ Important: Rails 8 Compatibility

This application has been fully updated for Rails 8. All deprecated configuration has been removed. See **RAILS8_FIXES.md** for detailed information about fixes applied.

## Features

- **Problem Categories**: Drainage issues, potholes, graffiti, litter, street lighting, parking & traffic
- **Irish Councils**: 12 local councils integrated
- **Agency Directory**: 8+ agencies with contact information
- **Admin Panel**: Password-protected administration interface
- **Responsive Design**: Built with Tailwind CSS for mobile-first design
- **Interactive Components**: Stimulus JS controllers for user interactions

## Requirements

- Ruby 3.3.4
- Node.js 18+ (for npm)
- PostgreSQL 13+

## 🚀 Quick Start

```bash
cd /code/rails/who_fixes_this
git pull origin main
./bin/dev
```

Then open: **http://localhost:3000**

## Setup

### 1. Install Dependencies

```bash
./bin/setup
```

This will:
- Install Ruby gems
- Install npm packages
- Create and seed the database

### 2. Environment Configuration

Copy `.env.example` to `.env.local` and update if needed:

```bash
cp .env.example .env.local
```

Default admin password is `admin123`. Change via environment variable:

```bash
export ADMIN_PASSWORD="your-secure-password"
```

### 3. Development Server

Run the development server with:

```bash
./bin/dev
```

This starts:
- Rails server on `http://localhost:3000`
- Tailwind CSS watcher
- esbuild JavaScript bundler

### 4. Manual Setup (if needed)

```bash
# Install dependencies
bundle install
npm install

# Create database and load schema
bin/rails db:create
bin/rails db:migrate
bin/rails db:seed

# Start server
bin/rails server
```

## Project Structure

```
app/
├── models/              # 5 database models
├── controllers/         # 6 controllers
├── views/              # 11+ views with Tailwind CSS
├── javascript/
│   ├── controllers/    # 6 Stimulus JS controllers
│   └── application.js
├── assets/stylesheets/ # Tailwind CSS configuration
└── helpers/

config/
├── routes.rb           # Route definitions
├── database.yml        # Database configuration
├── environments/       # Dev/test/prod configs
└── initializers/       # App configuration

db/
├── migrate/            # 5 migrations
└── seeds.rb           # Seed data (6 categories, 12 councils, 8 agencies)
```

## Models

1. **ProblemCategory** - Issue types (drainage, roads, graffiti, etc.)
2. **Council** - Irish local councils
3. **Agency** - Organizations that handle specific issues
4. **ContactChannel** - Multiple contact methods per agency
5. **AgencyCategoryMapping** - Connects agencies to problem categories

## Controllers

1. **ProblemsController** - Public interface for browsing issues and agencies
2. **Admin::ApplicationController** - Base admin controller with authentication
3. **Admin::DashboardController** - Admin panel statistics
4. **Admin::CategoriesController** - Manage problem categories
5. **Admin::AgenciesController** - Manage agencies
6. **Admin::SessionsController** - Admin login/logout

## Stimulus JS Controllers

1. **category_selector** - Select problem categories
2. **agency_card** - Display and interact with agency information
3. **fade_in** - Smooth fade-in animations
4. **modal** - Modal dialog functionality
5. **form_validator** - Client-side form validation
6. **copy_to_clipboard** - Copy text to clipboard functionality

## Admin Access

Navigate to `http://localhost:3000/admin/login`

Default credentials:
- Password: `admin123`

## Database

### Sample Data Included

- 6 problem categories
- 12 Irish councils
- 8 pre-configured agencies with mappings

### Reset Database

```bash
bin/rails db:reset
```

## Deployment

### Ubuntu/Linux

1. Install dependencies:
```bash
sudo apt-get update
sudo apt-get install build-essential git ruby postgresql nodejs
```

2. Clone and setup:
```bash
git clone <repository>
cd whofixesthis
./bin/setup
```

3. Create system service (systemd):
```bash
sudo systemctl restart puma
```

4. Configure web server (nginx/apache):
See deployment guides for Rails 8

## Production Checklist

- [ ] Update admin password
- [ ] Set `RAILS_ENV=production`
- [ ] Configure PostgreSQL credentials
- [ ] Enable SSL/TLS
- [ ] Set up error tracking (Sentry, etc.)
- [ ] Configure backups
- [ ] Set up monitoring

## Development Notes

- CSS is compiled separately from JavaScript (Tailwind CSS)
- Stimulus JS provides interactive components without heavy frameworks
- Database uses PostgreSQL for reliability and scalability
- Seed data includes real Irish councils and agencies

## License

MIT
