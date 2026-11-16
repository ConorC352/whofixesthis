# 🚀 NEXT STEPS - Run These Commands on Ubuntu

## ✅ Latest Fix Applied

**Issue:** `LoadError: cannot load such file -- /code/rails/who_fixes_this/lib/tasks/config/environment`

**Fix:** Removed incorrect `require_relative "config/environment"` from `lib/tasks/custom.rake`

**Status:** ✅ Committed and pushed to main branch

---

## 🎯 Commands to Run on Ubuntu

### LATEST FIX: Issue #9 (mass_assignment_sanitizer) - RESOLVED ✅

If you got the error:
```
NoMethodError: undefined method 'mass_assignment_sanitizer=' for class ActiveRecord::Base
```

**This has been fixed!** Just pull the latest code.

### Step 1: Pull Latest Changes
```bash
cd /code/rails/who_fixes_this
git pull origin main
```

You should see:
```
From https://github.com/ConorC352/who_fixes_this
 * branch            main       -> FETCH_HEAD
Updating [commit-hash]..b2be52f
Fast-forward
 lib/tasks/custom.rake | 3 ---
 1 file changed, 3 deletions(-)
```

### Step 2: Run Setup
```bash
./bin/setup
```

Expected output:
```
== Installing dependencies ==
...
The Gemfile's dependencies are satisfied
...
== Preparing database ==
Created database 'whofixesthis_development'
Created database 'whofixesthis_test'
...
== Done! ==
```

### Step 3: Start Development Server
```bash
./bin/dev
```

Expected output:
```
18:xx:xx web.1  | started with pid xxxxx
18:xx:xx js.1   | started with pid xxxxx
18:xx:xx css.1  | started with pid xxxxx
...
18:xx:xx web.1  | * Listening on http://127.0.0.1:3000
```

### Step 4: Open in Browser
```
http://localhost:3000
```

---

## ✅ What to Verify

Once the app starts, check:

1. **Homepage loads** ✅
   - See 6 problem category buttons
   - See "Report a Problem" title
   - Tailwind styling looks clean

2. **Eircode lookup works** ✅
   - Enter Eircode: `D01 1AA` (Dublin)
   - Click "Find Responsible Body"
   - Should show Dublin City Council

3. **Admin panel works** ✅
   - Go to: http://localhost:3000/admin
   - Login with password: `admin123`
   - Should see admin dashboard

4. **Database is seeded** ✅
   - Admin shows 6+ categories
   - Admin shows 50+ agency records
   - Database queries work

---

## 🆘 If You Still Get Errors

### Common Issues & Fixes

**Error: "uninitialized constant Rack::Session"**
- Already fixed ✅ in `config/initializers/cookies.rb` and `session_store.rb`
- Just pull the latest code

**Error: "undefined method `raise_in_transactional_callbacks=`"**
- Already fixed ✅ in `config/initializers/active_record.rb`
- Just pull the latest code

**Error: "KeyError: key not found: DB_USER"**
- Already fixed ✅ in `config/database.yml` (now has defaults)
- Just pull the latest code

**Error: "LoadError: cannot load such file -- lib/tasks/config/environment"**
- Already fixed ✅ in `lib/tasks/custom.rake` (removed bad require)
- Just pull the latest code with: `git pull origin main`

**Database connection failed:**
```bash
# Make sure PostgreSQL is running
sudo service postgresql status

# Or check if it's installed
psql --version
```

**JavaScript/CSS not loading:**
```bash
# Stop dev server (Ctrl+C)
npm install
npm audit fix
npm update browserslist
./bin/dev
```

---

## 📊 Quick Summary

| File | Issue | Status |
|------|-------|--------|
| `bin/rails` | Missing APP_PATH constant | ✅ Fixed |
| `config/initializers/cookies.rb` | Deprecated Rack::Session | ✅ Fixed |
| `config/initializers/session_store.rb` | Deprecated Rack::Session | ✅ Fixed |
| `config/initializers/active_record.rb` | Deprecated callback config | ✅ Fixed |
| `config/environments/development.rb` | Missing eager_load setting | ✅ Fixed |
| `config/environments/test.rb` | Deprecated cache_classes | ✅ Fixed |
| `config/database.yml` | Missing ENV defaults | ✅ Fixed |
| `lib/tasks/custom.rake` | Bad require_relative | ✅ Fixed |

**All 8 Rails 8 compatibility issues resolved!**

---

## 🎉 You're Almost There!

Just run the 4 commands above and the app should launch successfully. All compatibility issues have been fixed and pushed to the repository.

**Questions?** Check START_HERE.md or SETUP.md for more details.
