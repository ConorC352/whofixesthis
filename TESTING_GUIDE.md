# 🏁 WhoFixesThis MVP - Ready for Testing Checklist

## ✅ Pre-Testing Checklist

Before running `./bin/dev`, ensure:

- [ ] Ubuntu system with PostgreSQL installed and running
- [ ] Ruby 3.3.4 active (`ruby --version` should show 3.3.4)
- [ ] Node.js 18+ installed (`node --version`)
- [ ] npm installed (`npm --version`)
- [ ] Latest code pulled from GitHub

## 🚀 Starting the App

```bash
cd /code/rails/who_fixes_this
git pull origin main
./bin/dev
```

### Expected Output Sequence

**Step 1: Dependencies start (10-15 seconds)**
```
18:58:14 web.1  | started with pid XXXXX
18:58:14 js.1   | started with pid XXXXX
18:58:14 css.1  | started with pid XXXXX
```

**Step 2: JS and CSS bundlers compile (3-5 seconds)**
```
18:58:14 js.1   | [watch] build finished, watching for changes...
18:58:14 css.1  | Done in 232ms.
```

**Step 3: Rails initializes (3-5 seconds)**
```
18:58:15 web.1  | => Booting Puma
18:58:15 web.1  | => Rails 8.0.5.2 application starting in development
18:58:15 web.1  | Puma starting in single mode...
```

**Step 4: Server ready ✅**
```
18:58:15 web.1  | * Listening on http://127.0.0.1:3000
18:58:15 web.1  | Use Ctrl-C to stop
```

**Total time:** ~20 seconds

## 🧪 Testing Workflow

### 1. Verify Server is Running
```bash
curl http://localhost:3000
# Should return HTML (don't worry if it's messy in terminal)
```

### 2. Open in Browser
- Navigate to: http://localhost:3000
- Should see clean UI with 6 category buttons

### 3. Test Eircode Lookup
1. Click "Pothole" button
2. Enter Eircode: `D01 1AA`
3. Click "Find My Council"
4. Verify Dublin City Council appears with:
   - Contact info (phone, email, web)
   - Email template
   - Escalation steps

### 4. Test Admin Panel
1. Navigate to: http://localhost:3000/admin
2. Click password field
3. Enter: `admin123`
4. Click Login
5. Try creating a new category (or editing existing)

### 5. Run Auto-Tests
```bash
# In a new terminal
cd /code/rails/who_fixes_this
bash quick_verify.sh
```

Expected: All tests show ✅ or similar passes

### 6. Check Browser Console
1. Open DevTools (F12)
2. Go to Console tab
3. Should see NO red errors

## ⚠️ If Server Doesn't Start

### Error: "Cannot read package.json"
**Solution:** Already fixed - just pull latest
```bash
git pull origin main
```

### Error: "uninitialized constant Rack::Session"
**Solution:** Already fixed - pull latest
```bash
git pull origin main
```

### Error: "undefined method `raise_in_transactional_callbacks='"
**Solution:** Already fixed - pull latest
```bash
git pull origin main
```

### Port 3000 Already in Use
**Solution:** Kill the other process or use different port
```bash
# Find what's using port 3000
lsof -i :3000
# Kill it (replace XXXXX with PID)
kill -9 XXXXX

# Or use different port
./bin/dev -p 3001  # Then visit http://localhost:3001
```

### PostgreSQL Connection Error
**Solution:** Ensure PostgreSQL is running
```bash
# Start PostgreSQL
sudo service postgresql start
# Or if using Homebrew:
brew services start postgresql
```

## 📊 Database Verification

After server starts successfully:

```bash
# In a new terminal
cd /code/rails/who_fixes_this

# Check record counts
rails runner "puts 'Categories: ' + ProblemCategory.count.to_s"
rails runner "puts 'Councils: ' + Council.count.to_s"
rails runner "puts 'Agencies: ' + Agency.count.to_s"
rails runner "puts 'Contact Channels: ' + ContactChannel.count.to_s"
```

Expected:
- Categories: 6
- Councils: 12
- Agencies: 8+
- Contact Channels: 20+

## 📝 Documentation

| File | Use When |
|------|----------|
| **GETTING_STARTED.md** | First time setup |
| **RAILS8_FIXES.md** | Need to understand compatibility fixes |
| **TESTING_CHECKLIST.md** | Manual feature testing |
| **quick_verify.sh** | Auto-verify features work |
| **check_rails8_compat.sh** | Before starting server |
| **KAMAL_DIGITALOCEAN_GUIDE.md** | Ready to deploy |

## 🎯 Success Criteria

✅ Server starts with "Listening on http://127.0.0.1:3000"  
✅ Homepage loads with 6 category buttons  
✅ Eircode lookup returns correct council  
✅ Admin login works (password: admin123)  
✅ No JavaScript errors in browser console  
✅ Database has 50+ records  

## 🔧 Troubleshooting Command Reference

```bash
# Update browserslist (optional, removes warning)
npx update-browserslist-db@latest

# Rebuild database (if needed)
rails db:drop db:create db:migrate db:seed

# Reset to production state
rails db:reset

# Check Rails version
rails --version

# Stop the dev server
# Press Ctrl+C in terminal

# View logs
tail -f log/development.log

# Interactive Rails console
rails console

# Check all models
rails runner "puts ActiveRecord::Base.descendants.map(&:name).sort"
```

## 📞 Need Help?

If you encounter ANY error:
1. Take note of the exact error message
2. Check if it matches the troubleshooting section above
3. Try `git pull origin main` to get latest fixes
4. Share the full error trace in a new session

---

**You're ready!** Run `./bin/dev` and test the app. 🚀
