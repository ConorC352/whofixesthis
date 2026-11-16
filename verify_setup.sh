#!/bin/bash

# WhoFixesThis MVP - Pre-Startup Verification Script
# Run this BEFORE ./bin/dev to catch issues early

echo "🔍 WhoFixesThis MVP - Pre-Startup Verification"
echo "=============================================="
echo ""

cd /code/rails/who_fixes_this

passed=0
failed=0

# Check 1: Ruby version
echo -n "✓ Checking Ruby version... "
if ruby -v | grep -q "3.3.4"; then
  echo "✅ Ruby 3.3.4"
  ((passed++))
else
  echo "❌ Expected Ruby 3.3.4"
  ruby -v
  ((failed++))
fi

# Check 2: Bundler
echo -n "✓ Checking Bundler... "
if bundle --version > /dev/null 2>&1; then
  echo "✅ Bundler installed"
  ((passed++))
else
  echo "❌ Bundler not installed"
  ((failed++))
fi

# Check 3: PostgreSQL
echo -n "✓ Checking PostgreSQL... "
if psql --version > /dev/null 2>&1; then
  echo "✅ PostgreSQL installed"
  ((passed++))
else
  echo "❌ PostgreSQL not installed"
  ((failed++))
fi

# Check 4: Node/npm
echo -n "✓ Checking Node.js... "
if node -v > /dev/null 2>&1; then
  echo "✅ Node $(node -v)"
  ((passed++))
else
  echo "❌ Node.js not installed"
  ((failed++))
fi

# Check 5: npm packages installed
echo -n "✓ Checking npm packages... "
if [ -d "node_modules" ]; then
  echo "✅ node_modules exists"
  ((passed++))
else
  echo "❌ node_modules not found (run: npm install)"
  ((failed++))
fi

# Check 6: Gems installed
echo -n "✓ Checking gems... "
if bundle check > /dev/null 2>&1; then
  echo "✅ All gems installed"
  ((passed++))
else
  echo "❌ Missing gems (run: bundle install)"
  ((failed++))
fi

# Check 7: Database exists
echo -n "✓ Checking database... "
if psql -lqt | cut -d \| -f 1 | grep -qw "whofixesthis_development"; then
  echo "✅ Database exists"
  ((passed++))
else
  echo "❌ Database not created (run: rails db:create)"
  ((failed++))
fi

# Check 8: Migrations run
echo -n "✓ Checking migrations... "
if rails db:migrate:status 2>/dev/null | grep -q "up"; then
  echo "✅ Migrations applied"
  ((passed++))
else
  echo "❌ Migrations not applied (run: rails db:migrate)"
  ((failed++))
fi

# Check 9: Seeds loaded
echo -n "✓ Checking seeds... "
if rails runner "puts ProblemCategory.count > 0" 2>/dev/null | grep -q "true"; then
  count=$(rails runner "puts ProblemCategory.count" 2>/dev/null)
  echo "✅ Seeds loaded ($count categories)"
  ((passed++))
else
  echo "❌ Seeds not loaded (run: rails db:seed)"
  ((failed++))
fi

# Check 10: config files
echo -n "✓ Checking critical config files... "
files_ok=true
for file in config/database.yml config/boot.rb config/application.rb bin/rails; do
  if [ ! -f "$file" ]; then
    echo "❌ Missing: $file"
    files_ok=false
    ((failed++))
  fi
done
if [ "$files_ok" = true ]; then
  echo "✅ All config files present"
  ((passed++))
fi

echo ""
echo "=============================================="
echo "Results: ✅ $passed passed, ❌ $failed failed"
echo ""

if [ $failed -eq 0 ]; then
  echo "🚀 All checks passed! Ready to run: ./bin/dev"
else
  echo "⚠️  Please fix the above issues before running ./bin/dev"
fi
