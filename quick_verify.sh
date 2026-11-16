#!/bin/bash

# WhoFixesThis MVP - Quick Verification Script
# Run this after ./bin/dev is successfully running

set -e

echo "🧪 WhoFixesThis MVP - Verification Tests"
echo "========================================"
echo ""

# Color codes
GREEN='\033[0;32m'
RED='\033[0;31m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

# Test 1: Server Responding
echo -n "Test 1: Server responding... "
if curl -s http://localhost:3000 > /dev/null 2>&1; then
  echo -e "${GREEN}✓ PASS${NC}"
else
  echo -e "${RED}✗ FAIL${NC} - Server not running at localhost:3000"
  exit 1
fi

# Test 2: Homepage loads
echo -n "Test 2: Homepage has category buttons... "
if curl -s http://localhost:3000 | grep -q "Pothole"; then
  echo -e "${GREEN}✓ PASS${NC}"
else
  echo -e "${RED}✗ FAIL${NC} - Homepage missing content"
  exit 1
fi

# Test 3: Admin page exists
echo -n "Test 3: Admin panel accessible... "
if curl -s http://localhost:3000/admin | grep -q "Login"; then
  echo -e "${GREEN}✓ PASS${NC}"
else
  echo -e "${RED}✗ FAIL${NC} - Admin page not accessible"
  exit 1
fi

# Test 4: Database - Count records
echo -n "Test 4: Database has seed data... "
RECORD_COUNT=$(rails runner "puts ProblemCategory.count + Agency.count + Council.count + ContactChannel.count + EircodeMapping.count" 2>/dev/null || echo "0")
if [ "$RECORD_COUNT" -gt 30 ]; then
  echo -e "${GREEN}✓ PASS${NC} ($RECORD_COUNT records)"
else
  echo -e "${YELLOW}! WARNING${NC} - Only $RECORD_COUNT records (expected 50+)"
fi

# Test 5: Problem Categories
echo -n "Test 5: 6 problem categories exist... "
CATEGORY_COUNT=$(rails runner "puts ProblemCategory.count" 2>/dev/null || echo "0")
if [ "$CATEGORY_COUNT" -eq 6 ]; then
  echo -e "${GREEN}✓ PASS${NC} ($CATEGORY_COUNT)"
else
  echo -e "${YELLOW}! WARNING${NC} - Found $CATEGORY_COUNT categories (expected 6)"
fi

# Test 6: Councils
echo -n "Test 6: Irish councils seeded... "
COUNCIL_COUNT=$(rails runner "puts Council.count" 2>/dev/null || echo "0")
if [ "$COUNCIL_COUNT" -gt 5 ]; then
  echo -e "${GREEN}✓ PASS${NC} ($COUNCIL_COUNT councils)"
else
  echo -e "${RED}✗ FAIL${NC} - Only $COUNCIL_COUNT councils"
fi

# Test 7: Eircode mapping
echo -n "Test 7: Eircode mappings exist... "
EIRCODE_COUNT=$(rails runner "puts EircodeMapping.count" 2>/dev/null || echo "0")
if [ "$EIRCODE_COUNT" -gt 5 ]; then
  echo -e "${GREEN}✓ PASS${NC} ($EIRCODE_COUNT mappings)"
else
  echo -e "${RED}✗ FAIL${NC} - Only $EIRCODE_COUNT mappings"
fi

echo ""
echo "========================================"
echo -e "${GREEN}✅ All verification tests completed!${NC}"
echo ""
echo "Next steps:"
echo "1. Open http://localhost:3000 in your browser"
echo "2. Try the Eircode lookup (D01 1AA for Dublin)"
echo "3. Test admin login (password: admin123)"
echo "4. Check the browser console for JS errors"
