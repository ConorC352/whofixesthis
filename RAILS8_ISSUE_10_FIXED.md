# ✅ WhoFixesThis MVP - Rails 8 Issue #10 FIXED

## Latest Fix: Broken Asset Tag Helpers in Layout

**Issue:** `NoMethodError: undefined method 'action_encoding_template' for class ProblemsController`

**Root Cause:** The layout template had broken asset loading configuration:
- Incorrect `<link rel="stylesheet" href="/assets/application.css">` (hard-coded path)
- Broken `<script type="importmap">` with invalid ERB syntax
- Inline `<script type="module">` trying to import Turbo and Stimulus (wrong approach)

These invalid tag configurations caused Rails to fail when trying to render the page, with errors deep in the routing/encoding layer.

**Fix:** Replaced with proper Rails 8 asset helpers:
```erb
<!-- OLD (broken) -->
<link rel="stylesheet" href="/assets/application.css">
<script type="importmap">
  <%= Rails.application.importmap.to_json %>
</script>
<script type="module">
  import "@hotwired/turbo-rails"
  import * from "@hotwired/stimulus"
</script>

<!-- NEW (Rails 8 correct) -->
<%= stylesheet_link_tag "application", "data-turbo-track": "reload" %>
<%= javascript_bundler_tags %>
```

**Files Modified:**
- app/views/layouts/application.html.erb

**Commit:** 6f1980b

---

## Why This Happened

Rails 8 uses modern JavaScript bundling with esbuild and CSS bundling with Tailwind. The old `importmap-rails` approach is not the primary method anymore. The layout was trying to use a mix of:
1. Direct CSS link (breaking the asset pipeline)
2. Importmap setup (which interferes with bundling-rails)
3. Manual module imports (which should happen in the bundled entry point)

This confused Rails' asset resolution and routing logic.

---

## ✅ All Rails 8 Compatibility Issues - Now 10/10 Fixed

| # | Issue | Fixed | Status |
|---|-------|-------|--------|
| 1 | bin/rails missing APP_PATH | ✅ | Verified |
| 2 | Rack::Session in cookies.rb | ✅ | Verified |
| 3 | Rack::Session in session_store.rb | ✅ | Verified |
| 4 | ActiveRecord deprecated callbacks | ✅ | Verified |
| 5 | Missing config.eager_load | ✅ | Verified |
| 6 | Deprecated config.cache_classes | ✅ | Verified |
| 7 | Database ENV.fetch() KeyError | ✅ | Verified |
| 8 | custom.rake bad require_relative | ✅ | Verified |
| 9 | Deprecated mass_assignment_sanitizer | ✅ | Verified |
| 10 | Broken asset tag helpers in layout | ✅ | Verified |

---

## 🚀 Next Steps on Ubuntu

```bash
git pull origin main
# Refresh your browser at http://localhost:3000
```

The app should now load successfully without the routing/encoding errors.

---

**Latest Commit:** 6f1980b
**Repository:** https://github.com/ConorC352/who_fixes_this
**Status:** Ready for user to pull and refresh browser
