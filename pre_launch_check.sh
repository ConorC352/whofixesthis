#!/bin/bash
# WhoFixesThis MVP - Pre-Launch Verification Checklist
# Run this BEFORE attempting setup to ensure everything is ready

echo "🔍 WhoFixesThis MVP - Pre-Launch Checklist"
echo "==========================================="
echo ""

# Color codes
GREEN='\033[0;32m'
RED='\033[0;31m'
YELLOW='\033[1;33m'
NC='\033[0m'

cd /code/rails/who_fixes_this 2>/dev/null || { echo "❌ Not in app directory. Run: cd /code/rails/who_fixes_this"; exit 1; }

echo "✓ Directory verified: /code/rails/who_fixes_this"
echo ""

# Check 1: Git
echo -n "Checking git repository... "
if git rev-parse --git-dir > /dev/null 2>&1; then
  latest=$(git log -1 --pretty=format:"%h - %s")
  echo -e "${GREEN}✅${NC} Latest: $latest"
else
  echo -e "${RED}❌ Not a git repository${NC}"
  exit 1
fi

# Check 2: Ruby
echo -n "Checking Ruby version... "
if ruby -v | grep -q "3.3.4"; then
  echo -e "${GREEN}✅ Ruby 3.3.4${NC}"
else
  echo -e "${RED}❌${NC}"
  ruby -v
  exit 1
fi

# Check 3: PostgreSQL
echo -n "Checking PostgreSQL... "
if psql --version > /dev/null 2>&1; then
  version=$(psql --version)
  echo -e "${GREEN}✅${NC} $version"
else
  echo -e "${RED}❌ PostgreSQL not found${NC}"
  exit 1
fi

# Check 4: PostgreSQL running
echo -n "Checking if PostgreSQL is running... "
if sudo systemctl is-active --quiet postgresql; then
  echo -e "${GREEN}✅ Running${NC}"
else
  echo -e "${YELLOW}⚠️  Not running${NC}"
  echo "  → Will be started during setup"
fi

# Check 5: Node.js
echo -n "Checking Node.js... "
if node -v > /dev/null 2>&1; then
  version=$(node -v)
  echo -e "${GREEN}✅${NC} $version"
else
  echo -e "${RED}❌ Node.js not found${NC}"
  exit 1
fi

# Check 6: npm
echo -n "Checking npm... "
if npm -v > /dev/null 2>&1; then
  version=$(npm -v)
  echo -e "${GREEN}✅${NC} $version"
else
  echo -e "${RED}❌ npm not found${NC}"
  exit 1
fi

# Check 7: Key files exist
echo ""
echo "Checking key files..."
files=("bin/setup" "bin/dev" "bin/rails" "config/database.yml" "config/boot.rb" "Gemfile" "package.json" "db/seeds.rb")
all_exist=true
for file in "${files[@]}"; do
  if [ -f "$file" ]; then
    echo -e "  ${GREEN}✅${NC} $file"
  else
    echo -e "  ${RED}❌${NC} $file missing"
    all_exist=false
  fi
done

if [ "$all_exist" = false ]; then
  echo "❌ Some required files are missing"
  exit 1
fi

# Check 8: Database config
echo ""
echo -n "Checking database config... "
if grep -q 'ENV.fetch("DB_USER", "postgres")' config/database.yml; then
  echo -e "${GREEN}✅${NC} Defaults configured"
else
  echo -e "${YELLOW}⚠️  May need update${NC}"
fi

# Check 9: Rails 8 fixes
echo ""
echo "Checking Rails 8 compatibility fixes..."
fixes_ok=true

echo -n "  bin/rails APP_PATH... "
if grep -q "APP_PATH = " bin/rails; then
  echo -e "${GREEN}✅${NC}"
else
  echo -e "${RED}❌${NC}"
  fixes_ok=false
fi

echo -n "  config.eager_load set... "
if grep -q "config.eager_load = false" config/environments/development.rb; then
  echo -e "${GREEN}✅${NC}"
else
  echo -e "${RED}❌${NC}"
  fixes_ok=false
fi

echo -n "  enable_reloading set... "
if grep -q "config.enable_reloading = " config/environments/test.rb; then
  echo -e "${GREEN}✅${NC}"
else
  echo -e "${RED}❌${NC}"
  fixes_ok=false
fi

echo -n "  No deprecated Rack::Session... "
if ! grep -r "Rack::Session::Cookie.serializer" config/initializers/ 2>/dev/null | grep -qv "^#"; then
  echo -e "${GREEN}✅${NC}"
else
  echo -e "${RED}❌${NC}"
  fixes_ok=false
fi

echo -n "  No deprecated raise_in_transactional... "
if ! grep -r "raise_in_transactional" config/ 2>/dev/null | grep -qv "^#"; then
  echo -e "${GREEN}✅${NC}"
else
  echo -e "${RED}❌${NC}"
  fixes_ok=false
fi

# Summary
echo ""
echo "==========================================="
if [ "$fixes_ok" = true ] && [ "$all_exist" = true ]; then
  echo -e "${GREEN}✅ ALL CHECKS PASSED${NC}"
  echo ""
  echo "Ready to run:"
  echo "  git pull origin main"
  echo "  ./bin/setup"
  echo "  ./bin/dev"
  echo ""
  echo "Then open: http://localhost:3000"
else
  echo -e "${RED}❌ SOME CHECKS FAILED${NC}"
  echo "Please fix the issues above before proceeding"
  exit 1
fi
