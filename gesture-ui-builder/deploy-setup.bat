@echo off
REM Gesture UI Builder - Quick Netlify Deployment Setup Script (Windows)
REM Run this script to prepare your project for Netlify deployment

echo.
echo 🚀 Gesture UI Builder - Netlify Deployment Setup
echo ==================================================
echo.

REM Check if we're in the right directory
if not exist "netlify.toml" (
    echo ❌ Error: netlify.toml not found. Please run this script from the project root.
    pause
    exit /b 1
)

echo ✅ Found netlify.toml
echo.

REM Check Node.js version
for /f "tokens=*" %%i in ('node -v') do set NODE_VERSION=%%i
echo ✅ Node.js version: %NODE_VERSION%

where npm >nul 2>nul
if %errorlevel% neq 0 (
    echo ❌ npm not found. Please install Node.js from https://nodejs.org
    pause
    exit /b 1
)

echo ✅ npm found
echo.

REM Install client dependencies
echo 📦 Installing client dependencies...
cd client
call npm install

if not exist "node_modules" (
    echo ❌ Failed to install client dependencies
    pause
    exit /b 1
)

echo ✅ Client dependencies installed
echo.

REM Build client
echo 🔨 Building React app...
call npm run build

if not exist "dist" (
    echo ❌ Build failed - dist folder not created
    pause
    exit /b 1
)

echo ✅ Client build successful
echo.

REM Return to root
cd ..

REM Check backend
echo 📦 Checking server dependencies...
cd server

if not exist "node_modules" (
    echo Installing server dependencies...
    call npm install
)

echo ✅ Server setup complete
echo.

cd ..

echo ==================================================
echo ✅ Preparation Complete!
echo.
echo Next Steps:
echo ===========
echo.
echo 1. Push to GitHub:
echo    git add .
echo    git commit -m "Prepare for Netlify deployment"
echo    git push origin main
echo.
echo 2. Deploy Backend (Railway):
echo    - Visit https://railway.app
echo    - Connect your GitHub repository
echo    - Set root directory to 'server'
echo    - Add environment variables:
echo      * DATABASE_URL (from PostgreSQL service)
echo      * JWT_SECRET
echo      * NODE_ENV=production
echo    - Note your Railway URL
echo.
echo 3. Deploy Frontend (Netlify):
echo    - Visit https://app.netlify.com
echo    - Click 'Add new site' → 'Import an existing project'
echo    - Select your GitHub repository
echo    - Base directory: 'client'
echo    - Build command: 'npm install && npm run build'
echo    - Publish directory: 'client/dist'
echo    - Add environment variable:
echo      * VITE_API_URL = https://your-railway-url/api
echo.
echo 4. Test:
echo    - Visit your Netlify site
echo    - Test gesture detection
echo    - Test API calls (projects, auth, etc.)
echo.
echo 📚 For detailed instructions, see:
echo    - NETLIFY_DEPLOYMENT.md
echo    - RAILWAY_DEPLOYMENT.md
echo.
echo ==================================================
pause
