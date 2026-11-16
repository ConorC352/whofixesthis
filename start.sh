#!/bin/bash

# WhoFixesThis MVP - Complete Setup & Launch Script
# This script will set up the database and start the dev server

set -e

echo "🚀 WhoFixesThis MVP - Setup & Launch"
echo "====================================="
echo ""

cd /code/rails/who_fixes_this

# Step 1: Pull latest code
echo "📥 Pulling latest code from GitHub..."
git pull origin main
echo "✅ Code updated"
echo ""

# Step 2: Run bin/setup
echo "⚙️  Running setup (installing gems, npm packages, creating database)..."
echo "   This may take 2-3 minutes..."
echo ""
./bin/setup
echo ""
echo "✅ Setup complete!"
echo ""

# Step 3: Start dev server
echo "🌐 Starting development server..."
echo "   Press Ctrl+C to stop"
echo "   Once running, open: http://localhost:3000"
echo ""
./bin/dev
