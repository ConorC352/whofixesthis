#!/bin/bash
# WhoFixesThis MVP - Final Verification Checklist
# Run this after the server starts to confirm everything works

echo "🎯 WhoFixesThis MVP - Post-Launch Verification"
echo "=============================================="
echo ""
echo "Run this script AFTER ./bin/dev starts the server"
echo "Opens tests in a new terminal while dev server keeps running"
echo ""

passed=0
failed=0

# Color codes
GREEN='\033[0;32m'
RED='\033[0;31m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

echo "⏳ Waiting 3 seconds for server to stabilize..."
sleep 3

# Test 1: Server listening
echo ""
echo -n "🌐 Test 1: Server is listening on port 3000... "
if curl -s http://localhost:3000 > /dev/null 2>&1; then
  echo -e "${GREEN}✅ PASS${NC}"
  ((passed++))
else
  echo -e "${RED}❌ FAIL${NC}"
  echo "   Server not responding on http://localhost:3000"
  ((failed++))
fi

# Test 2: Homepage loads
echo -n "🏠 Test 2: Homepage loads with correct content... "
if curl -s http://localhost:3000 | grep -q "Find Your Issue"; then
  echo -e "${GREEN}✅ PASS${NC}"
  ((passed++))
else
  echo -e "${RED}❌ FAIL${NC}"
  echo "   Homepage missing expected content"
  ((failed++))
fi

# Test 3: Categories present
echo -n "📋 Test 3: Problem categories displayed... "
categories=$(curl -s http://localhost:3000 | grep -o "btn-category" | wc -l)
if [ "$categories" -ge 6 ]; then
  echo -e "${GREEN}✅ PASS${NC} ($categories categories)"
  ((passed++))
else
  echo -e "${RED}❌ FAIL${NC}"
  echo "   Expected 6+ categories, found: $categories"
  ((failed++))
fi

# Test 4: Tailwind CSS loaded
echo -n "🎨 Test 4: Tailwind CSS is loaded... "
if curl -s http://localhost:3000 | grep -q "application.css"; then
  echo -e "${GREEN}✅ PASS${NC}"
  ((passed++))
else
  echo -e "${YELLOW}⚠️  WARNING${NC}"
  echo "   CSS reference not found (may still load)"
fi

# Test 5: JavaScript loaded
echo -n "📱 Test 5: JavaScript is loaded... "
if curl -s http://localhost:3000 | grep -q "application.js"; then
  echo -e "${GREEN}✅ PASS${NC}"
  ((passed++))
else
  echo -e "${YELLOW}⚠️  WARNING${NC}"
  echo "   JS reference not found (may still load)"
fi

# Test 6: Admin login page exists
echo -n "🔐 Test 6: Admin login page accessible... "
if curl -s http://localhost:3000/admin/login | grep -q "password"; then
  echo -e "${GREEN}✅ PASS${NC}"
  ((passed++))
else
  echo -e "${RED}❌ FAIL${NC}"
  echo "   Admin login page not found"
  ((failed++))
fi

# Test 7: Database has data
echo -n "📊 Test 7: Database has seed data... "
if rails runner "exit ProblemCategory.count >= 6" 2>/dev/null; then
  count=$(rails runner "puts ProblemCategory.count" 2>/dev/null)
  echo -e "${GREEN}✅ PASS${NC} ($count categories in database)"
  ((passed++))
else
  echo -e "${RED}❌ FAIL${NC}"
  echo "   Database appears to be empty"
  ((failed++))
fi

# Test 8: Councils in database
echo -n "🏛️  Test 8: Irish councils loaded in database... "
if rails runner "exit Council.count >= 10" 2>/dev/null; then
  count=$(rails runner "puts Council.count" 2>/dev/null)
  echo -e "${GREEN}✅ PASS${NC} ($count councils)"
  ((passed++))
else
  echo -e "${RED}❌ FAIL${NC}"
  echo "   Councils not found in database"
  ((failed++))
fi

# Test 9: Agencies in database
echo -n "🏢 Test 9: Government agencies loaded... "
if rails runner "exit Agency.count >= 5" 2>/dev/null; then
  count=$(rails runner "puts Agency.count" 2>/dev/null)
  echo -e "${GREEN}✅ PASS${NC} ($count agencies)"
  ((passed++))
else
  echo -e "${RED}❌ FAIL${NC}"
  echo "   Agencies not found in database"
  ((failed++))
fi

# Test 10: Contact channels
echo -n "📞 Test 10: Contact channels in database... "
if rails runner "exit ContactChannel.count >= 10" 2>/dev/null; then
  count=$(rails runner "puts ContactChannel.count" 2>/dev/null)
  echo -e "${GREEN}✅ PASS${NC} ($count contact channels)"
  ((passed++))
else
  echo -e "${RED}❌ FAIL${NC}"
  echo "   Contact channels not found"
  ((failed++))
fi

echo ""
echo "=============================================="
echo "📊 Results Summary"
echo "=============================================="
echo -e "✅ Passed: ${GREEN}${passed}${NC}"
echo -e "❌ Failed: ${RED}${failed}${NC}"
echo ""

if [ $failed -eq 0 ]; then
  echo -e "${GREEN}🎉 ALL TESTS PASSED!${NC}"
  echo ""
  echo "Your WhoFixesThis MVP is fully operational!"
  echo ""
  echo "Next steps:"
  echo "1. Open http://localhost:3000 in your browser"
  echo "2. Try the category selector"
  echo "3. Enter an Eircode (e.g., D01 1AA for Dublin)"
  echo "4. Check the results page"
  echo "5. Login to admin at http://localhost:3000/admin (password: admin123)"
  echo ""
  echo "Press Ctrl+C in the ./bin/dev terminal to stop the server"
else
  echo -e "${RED}⚠️  Some tests failed${NC}"
  echo ""
  echo "Common fixes:"
  echo "1. Ensure database was created: rails db:create"
  echo "2. Run migrations: rails db:migrate"
  echo "3. Seed data: rails db:seed"
  echo "4. Restart dev server: Ctrl+C then ./bin/dev"
fi
