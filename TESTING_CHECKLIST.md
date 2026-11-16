# WhoFixesThis MVP Testing Checklist

## ✅ Prerequisites
- [ ] `./bin/dev` running (should see "Started Puma")
- [ ] Server accessible at http://localhost:3000
- [ ] Database seeded with 50+ records

## 🏠 Homepage Tests
- [ ] Page loads at http://localhost:3000
- [ ] 6 category buttons visible (Pothole, Housing, etc.)
- [ ] Tailwind CSS styling applied (clean, responsive UI)
- [ ] All buttons are clickable

## 🔍 Eircode Lookup Flow
1. Click any category (e.g., "Pothole")
2. Enter Eircode: `D01 1AA` (Dublin)
3. Click "Find My Council"
4. Verify results show:
   - [ ] Dublin City Council appears as responsible body
   - [ ] Contact channels visible (phone, email, web form)
   - [ ] Email template populated
   - [ ] Escalation steps shown

## 🧪 Test Cases
### Pothole Category + D01 (Dublin)
Expected: Dublin City Council

### Housing Category + V94 (Waterford)
Expected: Waterford City & County Council

### Streetlight + H91 (Galway)
Expected: Galway City Council

## 🔐 Admin Panel
1. Navigate to http://localhost:3000/admin
2. Login with password: `admin123`
3. Verify:
   - [ ] Can see list of problem categories
   - [ ] Can add new category
   - [ ] Can edit existing category
   - [ ] Can delete category

## 🎨 UI/UX Checks
- [ ] Responsive on mobile (use browser DevTools)
- [ ] All links clickable
- [ ] Form submissions work
- [ ] No JavaScript console errors
- [ ] Tailwind colors applied correctly

## 🚀 Performance
- [ ] Page loads in <2 seconds
- [ ] No N+1 queries visible in Rails log
- [ ] CSS/JS bundles load correctly

## 📝 Final Verification
Run automated tests:
```bash
bash verify.sh
```

Should see: "✅ All verification tests passed!"
