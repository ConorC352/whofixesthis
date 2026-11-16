# Testing Guide - WhoFixesThis.ie

Complete testing guide to verify the application works correctly on Ubuntu.

## Quick Test (5 minutes)

```bash
cd /code/rails/whofixesthis

# 1. Run setup
./bin/setup

# 2. Run verification script
bash verify.sh

# 3. If all tests pass, start the server
./bin/dev

# 4. Visit in browser
# http://localhost:3000
```

## Detailed Testing

### Step 1: Clone and Setup (10 minutes)

```bash
# Clone repository
cd /code/rails
git clone https://github.com/ConorC352/who_fixes_this.git whofixesthis
cd whofixesthis

# Check Ruby version
ruby --version    # Should be 3.3.4

# Install gems and npm packages
./bin/setup

# This runs:
# - bundle install
# - npm install
# - rails db:create
# - rails db:migrate
# - rails db:seed
```

### Step 2: Verify Installation (5 minutes)

```bash
# Run automated verification script
bash verify.sh

# Expected output:
# Testing: Ruby 3.3.4 installed ... ✓ PASS
# Testing: Rails 8.0 installed ... ✓ PASS
# ... (all tests should pass)
# ✓ All tests passed!
```

**If verification fails:**
- Check `bundle install` output for missing gems
- Check `npm install` output for missing packages
- Verify PostgreSQL is running: `psql --version`
- Check database connection: `rails db:version`

### Step 3: Check Database (3 minutes)

```bash
# Verify database was created and seeded
rails console

# In Rails console:
ProblemCategory.count  # Should output 6
Council.count          # Should output 12
Agency.count           # Should output 8
ContactChannel.count   # Should output 24

# Test Eircode lookup
Council.find_by(name: "Dublin City Council")
  # => #<Council:... name="Dublin City Council" county="Dublin" eircode_prefixes="D01,D02,D03,D04,D05,D06,D07,D08,D09,D10,D11,D12,D13,D14,D15,D16,D17,D18,D22">

exit
```

### Step 4: Start Development Server (2 minutes)

```bash
# Start the development server
./bin/dev

# Expected output:
# 18:30:00 web.1  | Started Puma
# 18:30:02 js.1   | [js] build finished
# 18:30:03 css.1  | Done in 500ms

# Server runs on: http://localhost:3000
```

**If server fails to start:**
- Check if port 3000 is in use: `lsof -i :3000`
- Kill existing process: `kill -9 <PID>`
- Try again: `./bin/dev`

### Step 5: Test Public Features (10 minutes)

#### Homepage
1. Visit: http://localhost:3000
2. Verify you see:
   - "WhoFixesThis" header
   - 6 problem category buttons
   - Eircode input field
   - Clean Tailwind CSS styling

#### Category Selection
1. Click "Pothole" button
2. Verify button is highlighted
3. Click another category
4. Verify previous one is deselected

#### Eircode Lookup
1. Select "Pothole" category
2. Enter Eircode: `D01` (Dublin)
3. Click "Find Responsible Body"
4. Verify you see:
   - Dublin City Council as responsible body
   - Contact information (phone, email, web)
   - Escalation steps
   - Email template to copy

#### Try Different Councils
1. Test Eircode: `C01` (Cork) → Cork City Council
2. Test Eircode: `G01` (Galway) → Galway City Council
3. Test Eircode: `L01` (Limerick) → Limerick City and County Council

#### Email Template
1. Click "Copy Email Template" button
2. Verify button text changes to "Copied!"
3. Paste in text editor to verify content

### Step 6: Test Admin Panel (10 minutes)

#### Admin Login
1. Visit: http://localhost:3000/admin/login
2. Enter password: `admin123`
3. Click "Login"
4. Verify redirect to admin dashboard

**If password doesn't work:**
- Verify ADMIN_PASSWORD environment variable (if set)
- Default is "admin123" - check config/initializers/constants.rb

#### Admin Dashboard
1. Verify you see dashboard with:
   - Total categories count
   - Total agencies count
   - Quick navigation links

#### Create Category
1. Click "New Category"
2. Fill form:
   - Name: "Street Flooding"
   - Description: "Water accumulation on roads"
   - Escalation Steps: "1. Report to council\n2. Follow up"
3. Click "Create"
4. Verify redirect to categories list
5. Verify new category appears in list
6. Homepage now shows 7 categories

#### Edit Category
1. Click "Edit" on any category
2. Change description
3. Click "Update"
4. Verify changes saved

#### Delete Category (if implemented)
1. Click "Delete" on a category
2. Verify confirmation dialog
3. Confirm deletion
4. Verify category removed from list

#### Manage Agencies
1. Navigate to Agencies section
2. Verify list of 8+ agencies
3. Create new agency:
   - Name: "Transport Authority"
   - Type: "Agency"
   - Description: "Public transport oversight"
4. Add contact channel (optional)

### Step 7: Check Assets & Styling (3 minutes)

```bash
# Check asset compilation
ls -la app/assets/builds/
# Should contain:
# - application.js (bundled JavaScript)
# - application.css (compiled Tailwind)

# Verify CSS is working
curl http://localhost:3000 | grep -o 'application.css' # Should find reference
```

### Step 8: Check Logs (5 minutes)

```bash
# While ./bin/dev is running, check logs

# In another terminal:
# View Rails logs
tail -f log/development.log

# Look for:
# - No ERROR messages
# - Successful database queries
# - Completed requests (200 status codes)

# Check for asset compilation
# Look for esbuild and tailwindcss messages
```

## Automated Testing Commands

```bash
# Run all verification tests
bash verify.sh

# Run specific Rails tests
rails test                    # Run all tests
rails test:models            # Test models only
rails test:controllers       # Test controllers only

# Check database integrity
rails db:check               # Verify schema

# Rails console for manual testing
rails console
```

## Manual Testing Checklist

Use this checklist to verify everything works:

### Public Site
- [ ] Homepage loads at http://localhost:3000
- [ ] Can see 6 problem categories
- [ ] Can select categories (highlight changes)
- [ ] Eircode input field works
- [ ] Can lookup "D01" → Dublin City Council
- [ ] Can lookup "C01" → Cork City Council
- [ ] Results page shows contact info
- [ ] Can copy email template
- [ ] Email template text copies to clipboard
- [ ] Mobile responsive (resize browser)
- [ ] All buttons have proper styling
- [ ] No console errors (F12 → Console tab)

### Admin Site
- [ ] Can login at /admin/login with "admin123"
- [ ] Dashboard loads after login
- [ ] Can create new category
- [ ] New category appears in list
- [ ] Can edit category
- [ ] Can view agencies list
- [ ] Can create new agency
- [ ] Can edit agency
- [ ] Session persists (page refresh stays logged in)
- [ ] Can logout (if logout implemented)

### Database
- [ ] 6 problem categories in database
- [ ] 12 councils in database
- [ ] 8+ agencies in database
- [ ] 24+ contact channels in database
- [ ] Category lookups work correctly
- [ ] Eircode prefix matching works

### Technical
- [ ] No Rails errors in console
- [ ] No JavaScript errors in browser console
- [ ] CSS loads and applies correctly
- [ ] JavaScript animations work (if any)
- [ ] Database queries are efficient
- [ ] No N+1 query issues

## Performance Testing

```bash
# Check page load time
time curl -I http://localhost:3000

# Should be under 1 second

# View ActiveRecord queries
rails console
ProblemCategory.count
# Check log/development.log for query time
```

## Deployment Testing

### Test Production Build Locally

```bash
# Build production Docker image
docker build -f Dockerfile.production -t whofixesthis:test .

# Run production image
docker run -it -p 3000:3000 whofixesthis:test

# Visit http://localhost:3000
# Should work identically to development
```

### Test Kamal Deployment

```bash
# Verify Kamal configuration
kamal config

# Should show:
# - Service name: whofixesthis
# - Image: whofixesthis
# - Servers configured
# - Secrets available

# Build Docker image
kamal build push

# This may take 5-10 minutes first time

# After successful build:
kamal deploy
```

## Troubleshooting Guide

### "Port 3000 already in use"
```bash
# Find process using port 3000
lsof -i :3000

# Kill it
kill -9 <PID>

# Try again
./bin/dev
```

### "Database connection refused"
```bash
# Verify PostgreSQL is running
psql --version
psql -U postgres -d template1 -c "SELECT 1"

# Or check if service is running
systemctl status postgresql

# If not running:
sudo systemctl start postgresql
```

### "gem not found" errors
```bash
# Reinstall gems
bundle install

# Update Gemfile.lock
bundle update

# Retry
./bin/dev
```

### "npm packages missing"
```bash
# Reinstall npm packages
npm install

# Clear cache
npm cache clean --force

# Reinstall
npm install

# Retry
./bin/dev
```

### "Asset compilation errors"
```bash
# Check esbuild
npm run build

# Check Tailwind CSS
npm run build:css

# If errors, check:
# - Syntax errors in CSS files
# - Missing imports in JavaScript
# - Tailwind config paths
```

### "Admin login not working"
```bash
# Check password in code
rails runner "puts ENV['ADMIN_PASSWORD']"

# If nil, it's using default "admin123"
# If set, check the value you entered

# Reset to default
unset ADMIN_PASSWORD
./bin/dev
# Try password: admin123
```

### "Seed data not loading"
```bash
# Check seeds.rb file
cat db/seeds.rb

# Run seeds manually
rails db:seed

# Check output for errors

# Verify data loaded
rails console
ProblemCategory.count  # Should be 6
```

## Success Criteria

Your installation is complete when:

✅ `./bin/setup` runs without errors  
✅ `bash verify.sh` shows all tests passing  
✅ `./bin/dev` starts without errors  
✅ Homepage loads at http://localhost:3000  
✅ Can lookup Eircode D01 → Dublin City Council  
✅ Admin login works with password "admin123"  
✅ Can create new category in admin panel  
✅ Database has 6 categories, 12 councils, 8+ agencies  
✅ Styling looks clean and professional  
✅ No console errors (F12 → Console tab)  

## Next Steps

After verification passes:

1. **Test on real DigitalOcean setup** (if deploying)
   - See KAMAL_DIGITALOCEAN_GUIDE.md

2. **User Acceptance Testing**
   - Have non-technical users test the app
   - Get feedback on UI/UX

3. **Performance Testing**
   - Load test with multiple users
   - Monitor database performance

4. **Security Audit**
   - Check for SQL injection vulnerabilities
   - Verify authentication is secure
   - Test password reset (if implemented)

5. **Production Deployment**
   - Deploy to DigitalOcean using Kamal
   - Monitor application performance
   - Set up error tracking

## Support

If tests fail:
1. Check the error message carefully
2. Run the specific failing test in isolation
3. Check log files: `tail -f log/development.log`
4. See Troubleshooting section above
5. Check GitHub issues: https://github.com/ConorC352/who_fixes_this/issues

Happy testing! 🎉
