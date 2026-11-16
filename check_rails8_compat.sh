#!/bin/bash

# WhoFixesThis MVP - Rails 8 Compatibility Check
# Scans for known deprecated patterns that could cause startup failures

set -e

echo "🔍 Rails 8 Compatibility Scan"
echo "=============================="
echo ""

ISSUES=0

# Check 1: Rack::Session::Cookie references
echo -n "Checking for Rack::Session::Cookie references... "
if grep -r "Rack::Session::Cookie" config/ 2>/dev/null; then
  echo "❌ FOUND - Remove deprecated Rack::Session::Cookie"
  ((ISSUES++))
else
  echo "✓ OK"
fi

# Check 2: raise_in_transactional_callbacks
echo -n "Checking for raise_in_transactional_callbacks... "
if grep -r "raise_in_transactional_callbacks" config/ 2>/dev/null; then
  echo "❌ FOUND - Remove deprecated raise_in_transactional_callbacks"
  ((ISSUES++))
else
  echo "✓ OK"
fi

# Check 3: cache_classes
echo -n "Checking for cache_classes (deprecated)... "
if grep -r "cache_classes" config/ 2>/dev/null; then
  echo "❌ FOUND - Replace cache_classes with enable_reloading"
  ((ISSUES++))
else
  echo "✓ OK"
fi

# Check 4: eager_load configuration
echo -n "Checking eager_load configuration... "
if grep -q "eager_load = false" config/environments/development.rb && \
   grep -q "eager_load = true" config/environments/production.rb; then
  echo "✓ OK"
else
  echo "❌ MISSING - Add eager_load configuration"
  ((ISSUES++))
fi

# Check 5: bin/rails has APP_PATH
echo -n "Checking bin/rails has APP_PATH... "
if grep -q "APP_PATH" bin/rails; then
  echo "✓ OK"
else
  echo "❌ MISSING - Add APP_PATH to bin/rails"
  ((ISSUES++))
fi

echo ""
echo "=============================="
if [ $ISSUES -eq 0 ]; then
  echo "✅ All compatibility checks passed!"
  echo "Ready to start: ./bin/dev"
else
  echo "❌ Found $ISSUES compatibility issue(s)"
  echo "Please fix before running ./bin/dev"
  exit 1
fi
