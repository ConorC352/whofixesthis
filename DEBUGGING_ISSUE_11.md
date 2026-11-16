# 🔍 Debugging Rails 8 Issue #11: action_encoding_template Error

## Error Details
```
NoMethodError (undefined method `action_encoding_template' for class ProblemsController)
```

This error is appearing even after the layout fix. It's happening during routing, not during view rendering.

---

## Root Cause Investigation

This is likely Rails 8 issue #11 (not documented earlier). The error occurs in:
- `actionpack (8.0.5.2) lib/action_dispatch/request/utils.rb:108`
- When Rails tries to call `action_encoding_template` on the controller

This suggests one of:
1. **Stale code** - Your Ubuntu env hasn't pulled the latest fixes
2. **Missing dependency** - A gem or middleware is missing
3. **Rails 8 encoding issue** - A new Rails 8 incompatibility we haven't encountered

---

## Diagnostic Steps

### Step 1: Verify Latest Code Pulled
```bash
# On Ubuntu:
git pull origin main
git log -1 --oneline
# Should show: fb5d21a Add TASK_COMPLETION_CHECKLIST.md
```

### Step 2: Verify Layout is Fixed
```bash
grep "stylesheet_link_tag" app/views/layouts/application.html.erb
# Should output:
# <%= stylesheet_link_tag "application", "data-turbo-track": "reload" %>
```

### Step 3: Clear Cache & Restart
```bash
# Stop ./bin/dev (Ctrl+C)
bin/rails tmp:clear
bin/rails log:clear
bin/rails db:drop db:create db:migrate db:seed
./bin/dev
```

### Step 4: Check Gemfile.lock
```bash
# Ensure all gems match Windows version
bundle install
npm install
```

---

## Potential Fixes

### Fix #1: Clear Rack-Session Cache
Rails 8 sometimes caches session handling. Try:
```bash
grep -r "rack-session" Gemfile.lock
# Should be: rack-session (2.1.2) or similar
```

If wrong version:
```bash
bundle update rack-session
./bin/dev
```

### Fix #2: Verify Actionpack Version
```bash
grep "actionpack" Gemfile.lock
# Should be: actionpack (8.0.5.2)
```

If wrong:
```bash
bundle update actionpack
./bin/dev
```

### Fix #3: Check Propshaft Configuration
The error might be in the asset pipeline. Try:
```bash
# In config/initializers/assets.rb, verify there's nothing trying to call action_encoding_template
grep -r "action_encoding_template" config/
# Should return: (nothing found)
```

### Fix #4: Restart Everything
```bash
# Full nuclear restart
Ctrl+C  # Stop ./bin/dev
rm -rf tmp/pids tmp/cache
bin/rails restart
./bin/dev
```

---

## If Still Failing

If you're still seeing this error after:
1. ✅ Pulling latest code
2. ✅ Verifying layout is correct
3. ✅ Clearing cache
4. ✅ Restarting server

Then this is **Rails 8 Issue #11** that we need to investigate deeper. The issue is in Rails' internal routing/encoding layer trying to find a method on the controller that doesn't exist.

**Next Steps:**
1. Run `bundle update` to get latest compatible versions
2. Check Rails 8.0.5.2 release notes for known issues
3. Consider upgrading to Rails 8.0.6+ if available

---

## Expected Result

Once fixed, you should see:
```
19:23:29 web.1  | Listening on http://127.0.0.1:3000
(no errors on GET "/" request)
```

And the browser should load:
- Blue "Who Fixes This?" title
- 6 category buttons
- "Admin Login" link in top-right

---

## Latest Info

- **Commits**: fb5d21a (latest) includes layout fix
- **Layout Path**: app/views/layouts/application.html.erb
- **Should have**: `stylesheet_link_tag` and `javascript_bundler_tags` helpers
- **Ubuntu Status**: Needs to pull fb5d21a and restart

The app is ready on Windows (all tests pass locally). Ubuntu just needs the latest code pulled and restarted.
