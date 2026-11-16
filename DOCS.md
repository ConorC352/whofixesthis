# 📖 WhoFixesThis MVP - Documentation Guide

Welcome! This guide helps you navigate all documentation for the WhoFixesThis MVP.

## 🚀 For Getting Started

**→ Read first:** [`LAUNCH.md`](LAUNCH.md)
- Overview of what you have
- How to launch the app
- What to expect

**→ Then follow:** [`SETUP.md`](SETUP.md)
- Complete setup instructions
- Three options (automated/manual/verify)
- Troubleshooting guide

**→ Alternative quick start:** [`GETTING_STARTED.md`](GETTING_STARTED.md)
- Quick reference guide
- Testing checklist
- Database information

---

## 🛠️ For Development

**→ Setup verification:** `bash verify_setup.sh`
- Checks all prerequisites before setup
- Identifies any missing dependencies
- Runs in <2 minutes

**→ Post-launch verification:** `bash check_launch.sh`
- Runs after `./bin/dev` starts the server
- Tests all core features
- Confirms database seeding

**→ Automated setup + launch:** `bash start.sh`
- One command to do everything
- Pulls latest code
- Runs setup and starts server

---

## 🔧 For Technical Details

**→ Rails 8 migration info:** [`RAILS8_FIXES.md`](RAILS8_FIXES.md)
- All Rails 7 → 8 compatibility fixes
- What was changed and why
- Code references

**→ Testing details:** [`TESTING_GUIDE.md`](TESTING_GUIDE.md)
- Manual feature testing checklist
- Expected behavior for each feature
- Sample Eircodes to test

---

## 📁 File Structure

```
whofixesthis/
├── LAUNCH.md                 ← START HERE: Overview
├── SETUP.md                  ← Full setup instructions
├── GETTING_STARTED.md        ← Quick reference
├── RAILS8_FIXES.md           ← Technical migration details
├── TESTING_GUIDE.md          ← Feature testing checklist
├── README.md                 ← Original project README
├── start.sh                  ← Automated setup + launch
├── verify_setup.sh           ← Pre-setup verification
├── check_launch.sh           ← Post-launch verification
│
├── app/
│   ├── controllers/          ← 5 controllers (public + admin)
│   ├── models/               ← 5 database models
│   ├── views/                ← 13 view templates
│   └── javascript/           ← Stimulus JS
│
├── config/
│   ├── boot.rb               ← Boot configuration
│   ├── application.rb        ← Rails app config
│   ├── routes.rb             ← URL routing (problems + admin)
│   ├── database.yml          ← PostgreSQL connection
│   ├── environments/         ← Dev/test/prod settings
│   ├── initializers/         ← Rails 8 compatibility fixes
│   └── deploy.yml            ← Kamal deployment config
│
├── db/
│   ├── migrate/              ← 5 database migrations
│   └── seeds.rb              ← 50+ seed records
│
├── bin/
│   ├── dev                   ← Development server launcher
│   ├── setup                 ← Automated setup script
│   └── rails                 ← Rails command wrapper (Rails 8 fix)
│
├── Gemfile                   ← Ruby dependencies
├── package.json              ← JavaScript dependencies
├── Procfile.dev              ← Development process definitions
└── Dockerfile                ← Docker container config
```

---

## 🎯 Common Tasks

### Launch the app
```bash
bash start.sh
# OR
./bin/setup && ./bin/dev
```

### Check prerequisites before setup
```bash
bash verify_setup.sh
```

### Verify everything works after launch
```bash
bash check_launch.sh
```

### Access admin panel
- URL: http://localhost:3000/admin
- Password: `admin123`

### Test a category lookup
1. Homepage: http://localhost:3000
2. Click a category (e.g., "Pothole")
3. Enter Eircode: `D01 1AA` (Dublin)
4. Click "Find My Council"
5. See Dublin City Council info

### Stop the server
```bash
Ctrl+C
```

### View database contents
```bash
rails console
# Then in console:
ProblemCategory.all        # 6 categories
Council.all                # 12 councils  
Agency.all                 # 8+ agencies
ContactChannel.all         # 24+ channels
```

### Reset database (careful!)
```bash
rails db:drop
rails db:create
rails db:migrate
rails db:seed
```

---

## ✅ What's Working

- ✅ Rails 8 compatibility (all deprecated code removed)
- ✅ Database schema (5 tables, 50+ seed records)
- ✅ Frontend (Tailwind CSS, responsive design)
- ✅ Admin panel (categories/agencies/councils management)
- ✅ Stimulus JS interactivity
- ✅ Docker configuration
- ✅ Kamal deployment config
- ✅ Full documentation
- ✅ Setup automation scripts

---

## 🎓 Learning Resources

### Understanding the app structure
- Review `app/models/` - Database models and relationships
- Review `app/controllers/` - Request handlers
- Review `app/views/` - HTML templates
- Review `config/routes.rb` - URL routing

### Understanding the database
- Review `db/migrate/` - Migration files
- Review `db/seeds.rb` - Seed data
- Run `rails db:schema:dump` to see current schema

### Understanding Rails 8 changes
- Read `RAILS8_FIXES.md` for detailed migration info
- Run `git log --oneline | grep Rails` to see all Rails 8 fixes
- Check `config/initializers/` for compatibility updates

---

## 🆘 If Something Goes Wrong

1. **Run verification:**
   ```bash
   bash verify_setup.sh
   ```

2. **Check SETUP.md troubleshooting section**

3. **Check logs:**
   ```bash
   # In another terminal:
   tail -f log/development.log
   ```

4. **Reset and try again:**
   ```bash
   ./bin/setup
   ./bin/dev
   ```

---

## 📚 Documentation Index

| Document | Purpose |
|----------|---------|
| **LAUNCH.md** | Overview and launch guide (read first!) |
| **SETUP.md** | Complete setup with 3 options + troubleshooting |
| **GETTING_STARTED.md** | Quick reference and testing guide |
| **RAILS8_FIXES.md** | Technical Rails 8 migration details |
| **TESTING_GUIDE.md** | Feature testing checklist |
| **README.md** | Original project info (features, requirements) |

---

## 🚀 You're Ready!

Pick a document above based on what you need:

- **Just want to launch?** → `LAUNCH.md` then `SETUP.md`
- **Setting up for first time?** → `SETUP.md`
- **Quick reference?** → `GETTING_STARTED.md`
- **Tech questions?** → `RAILS8_FIXES.md`
- **Testing?** → `TESTING_GUIDE.md` or `bash check_launch.sh`

Good luck! 🎉
