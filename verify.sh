#!/bin/bash
# WhoFixesThis.ie - Complete Verification Script
# Run this after ./bin/setup to verify the application works

set -e

echo "================================"
echo "WhoFixesThis.ie Verification Test"
echo "================================"
echo ""

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

# Test counter
TESTS_PASSED=0
TESTS_FAILED=0

test_command() {
  local description="$1"
  local command="$2"
  
  echo -n "Testing: $description ... "
  if eval "$command" > /dev/null 2>&1; then
    echo -e "${GREEN}✓ PASS${NC}"
    ((TESTS_PASSED++))
  else
    echo -e "${RED}✗ FAIL${NC}"
    ((TESTS_FAILED++))
  fi
}

echo "1. Checking Ruby & Rails Setup"
echo "================================"
test_command "Ruby 3.3.4 installed" "ruby --version | grep -q '3.3.4'"
test_command "Rails 8.0 installed" "rails --version | grep -q '8.0'"
test_command "Bundler installed" "bundle --version"
test_command "Node.js installed" "node --version"
test_command "npm installed" "npm --version"
echo ""

echo "2. Checking Database"
echo "================================"
test_command "PostgreSQL gem in Gemfile" "grep -q 'gem \"pg\"' Gemfile"
test_command "Database configured" "test -f config/database.yml"
test_command "Database created" "rails db:prepare 2>/dev/null || rails db:create"
echo ""

echo "3. Checking Database Schema"
echo "================================"
test_command "Migrations run" "rails db:version"
test_command "problem_categories table exists" "rails runner 'ProblemCategory.table_exists?' 2>/dev/null"
test_command "agencies table exists" "rails runner 'Agency.table_exists?' 2>/dev/null"
test_command "councils table exists" "rails runner 'Council.table_exists?' 2>/dev/null"
test_command "contact_channels table exists" "rails runner 'ContactChannel.table_exists?' 2>/dev/null"
echo ""

echo "4. Checking Seed Data"
echo "================================"
test_command "Categories seeded" "rails runner 'exit ProblemCategory.count >= 6 ? 0 : 1' 2>/dev/null"
test_command "Councils seeded" "rails runner 'exit Council.count >= 12 ? 0 : 1' 2>/dev/null"
test_command "Agencies seeded" "rails runner 'exit Agency.count >= 8 ? 0 : 1' 2>/dev/null"
test_command "Contact channels seeded" "rails runner 'exit ContactChannel.count >= 24 ? 0 : 1' 2>/dev/null"
echo ""

echo "5. Checking Models"
echo "================================"
test_command "ProblemCategory model exists" "test -f app/models/problem_category.rb"
test_command "Agency model exists" "test -f app/models/agency.rb"
test_command "Council model exists" "test -f app/models/council.rb"
test_command "ContactChannel model exists" "test -f app/models/contact_channel.rb"
test_command "AgencyCategoryMapping model exists" "test -f app/models/agency_category_mapping.rb"
echo ""

echo "6. Checking Controllers"
echo "================================"
test_command "ProblemsController exists" "test -f app/controllers/problems_controller.rb"
test_command "Admin application controller exists" "test -f app/controllers/admin/application_controller.rb"
test_command "Admin categories controller exists" "test -f app/controllers/admin/categories_controller.rb"
test_command "Admin agencies controller exists" "test -f app/controllers/admin/agencies_controller.rb"
test_command "Admin sessions controller exists" "test -f app/controllers/admin/sessions_controller.rb"
echo ""

echo "7. Checking Views"
echo "================================"
test_command "Problems index view exists" "test -f app/views/problems/index.html.erb"
test_command "Problems show view exists" "test -f app/views/problems/show.html.erb"
test_command "Admin login view exists" "test -f app/views/admin/sessions/new.html.erb"
test_command "Admin categories index exists" "test -f app/views/admin/categories/index.html.erb"
test_command "Admin agencies index exists" "test -f app/views/admin/agencies/index.html.erb"
echo ""

echo "8. Checking JavaScript"
echo "================================"
test_command "package.json exists" "test -f package.json"
test_command "node_modules installed" "test -d node_modules"
test_command "Stimulus installed" "npm list @hotwired/stimulus 2>/dev/null"
test_command "Turbo installed" "npm list @hotwired/turbo-rails 2>/dev/null"
test_command "esbuild installed" "npm list esbuild 2>/dev/null"
test_command "Tailwind installed" "npm list tailwindcss 2>/dev/null"
echo ""

echo "9. Checking Styling"
echo "================================"
test_command "Tailwind CSS config exists" "test -f tailwind.config.js"
test_command "Application CSS exists" "test -f app/assets/stylesheets/application.tailwind.css"
echo ""

echo "10. Checking Deployment Setup"
echo "================================"
test_command "Kamal gem in Gemfile" "grep -q 'gem \"kamal\"' Gemfile"
test_command "Deploy config exists" "test -f config/deploy.yml"
test_command "Production Dockerfile exists" "test -f Dockerfile.production"
test_command "bin/dev is executable" "test -x bin/dev"
test_command "bin/rails is executable" "test -x bin/rails"
echo ""

echo "11. Checking Rails Routes"
echo "================================"
test_command "Routes defined" "rails routes > /dev/null 2>&1"
test_command "Problems routes exist" "rails routes | grep -q 'problems'"
test_command "Admin routes exist" "rails routes | grep -q 'admin'"
echo ""

# Summary
echo "================================"
echo "Test Summary"
echo "================================"
echo -e "Passed: ${GREEN}${TESTS_PASSED}${NC}"
echo -e "Failed: ${RED}${TESTS_FAILED}${NC}"
echo ""

if [ $TESTS_FAILED -eq 0 ]; then
  echo -e "${GREEN}✓ All tests passed!${NC}"
  echo ""
  echo "Next step: Start the development server"
  echo "  ./bin/dev"
  echo ""
  echo "Then visit:"
  echo "  http://localhost:3000  (homepage)"
  echo "  http://localhost:3000/admin/login  (admin, password: admin123)"
  exit 0
else
  echo -e "${RED}✗ Some tests failed. See above for details.${NC}"
  exit 1
fi
