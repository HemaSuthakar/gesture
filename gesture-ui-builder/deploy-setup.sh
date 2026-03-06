#!/bin/bash
# Gesture UI Builder - Quick Netlify Deployment Setup Script
# Run this script to prepare your project for Netlify deployment

set -e

echo "🚀 Gesture UI Builder - Netlify Deployment Setup"
echo "=================================================="
echo ""

# Check if we're in the right directory
if [ ! -f "netlify.toml" ]; then
    echo "❌ Error: netlify.toml not found. Please run this script from the project root."
    exit 1
fi

echo "✅ Found netlify.toml"
echo ""

# Check Node.js version
NODE_VERSION=$(node -v)
echo "✅ Node.js version: $NODE_VERSION"

if ! command -v npm &> /dev/null; then
    echo "❌ npm not found. Please install Node.js and npm."
    exit 1
fi

echo "✅ npm found"
echo ""

# Install client dependencies
echo "📦 Installing client dependencies..."
cd client
npm install

if [ ! -d "node_modules" ]; then
    echo "❌ Failed to install client dependencies"
    exit 1
fi

echo "✅ Client dependencies installed"
echo ""

# Build client
echo "🔨 Building React app..."
npm run build

if [ ! -d "dist" ]; then
    echo "❌ Build failed - dist folder not created"
    exit 1
fi

echo "✅ Client build successful"
echo ""

# Return to root
cd ..

# Check backend
echo "📦 Checking server dependencies..."
cd server

if [ ! -d "node_modules" ]; then
    echo "Installing server dependencies..."
    npm install
fi

echo "✅ Server setup complete"
echo ""
cd ..

echo "=================================================="
echo "✅ Preparation Complete!"
echo ""
echo "Next Steps:"
echo "==========="
echo ""
echo "1. Push to GitHub:"
echo "   git add ."
echo "   git commit -m 'Prepare for Netlify deployment'"
echo "   git push origin main"
echo ""
echo "2. Deploy Backend (Railway):"
echo "   - Visit https://railway.app"
echo "   - Connect your GitHub repository"
echo "   - Set root directory to 'server'"
echo "   - Add environment variables:"
echo "     * DATABASE_URL (from PostgreSQL service)"
echo "     * JWT_SECRET"
echo "     * NODE_ENV=production"
echo "   - Note your Railway URL"
echo ""
echo "3. Deploy Frontend (Netlify):"
echo "   - Visit https://app.netlify.com"
echo "   - Click 'Add new site' → 'Import an existing project'"
echo "   - Select your GitHub repository"
echo "   - Base directory: 'client'"
echo "   - Build command: 'npm install && npm run build'"
echo "   - Publish directory: 'client/dist'"
echo "   - Add environment variable:"
echo "     * VITE_API_URL = https://your-railway-url/api"
echo ""
echo "4. Test:"
echo "   - Visit your Netlify site"
echo "   - Test gesture detection"
echo "   - Test API calls (projects, auth, etc.)"
echo ""
echo "📚 For detailed instructions, see:"
echo "   - NETLIFY_DEPLOYMENT.md"
echo "   - RAILWAY_DEPLOYMENT.md"
echo ""
echo "=================================================="
