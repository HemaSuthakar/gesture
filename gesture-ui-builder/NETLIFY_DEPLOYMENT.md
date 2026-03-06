# 🚀 Netlify Deployment Guide

Complete guide to deploy the Gesture UI Builder to Netlify **without changing any features**.

---

## 📋 Deployment Architecture

This project uses a **hybrid deployment model**:
- **Frontend**: React app deployed on Netlify (static)
- **Backend**: Express.js server deployed separately (recommended: Railway, Render, or Supabase)
- **Database**: PostgreSQL (hosted externally)

This approach preserves all features while optimizing for Netlify's serverless architecture.

---

## Part 1: Database Setup (Required First)

### Option A: Using Railway (Recommended - Simplest)
[Most straightforward option with PostgreSQL built-in]

1. **Create Railway Account**
   - Go to https://railway.app
   - Sign up with GitHub
   - Create a new project

2. **Add PostgreSQL Plugin**
   - Click "New"
   - Inside your project, add "PostgreSQL"
   - Wait for provisioning (~2 minutes)

3. **Get Database Credentials**
   - Click the PostgreSQL plugin
   - Under "Connect", copy `DATABASE_URL`
   - Format: `postgresql://user:pass@host:port/dbname`
   - **Save this** - you'll need it later

### Option B: Using Supabase (Alternative - PostgreSQL as a Service)

1. **Create Supabase Account**
   - Go to https://supabase.com
   - Sign up with GitHub
   - Create new project

2. **Get Connection String**
   - Go to Settings → Database
   - Copy "Connection string" (URI format)
   - **Save this** - you'll need it later

### Option C: Using Render (Alternative - Full Stack Ready)

1. **Create Render Account**
   - Go to https://render.com
   - Sign up with GitHub
   - Create PostgreSQL database

2. **Get Connection String**
   - Copy the `External Database URL`
   - **Save this** - you'll need it later

---

## Part 2: Backend Deployment (Express Server)

### Using Railway (Recommended)

1. **Create Backend Service on Railway**
   ```bash
   # In your local gesture-ui-builder directory
   cd server
   ```

2. **Connect to Railway**
   - Go to https://railway.app/new
   - Click "GitHub Repo"
   - Select your repository
   - Select `server` as the root directory
   - Click "Deploy"

3. **Configure Environment Variables**
   - In Railway dashboard, click your service
   - Go to "Variables"
   - Add the following:
     ```
     DATABASE_URL = [From PostgreSQL step above]
     JWT_SECRET = [Generate: openssl rand -base64 32]
     NODE_ENV = production
     PORT = 8000
     ```

4. **Enable Deployments**
   - Check auto-deployment on push
   - Save configuration
   - Railway will auto-build and deploy

5. **Get Backend URL**
   - Go to "Settings" → "Domains"
   - Copy your Railway domain (e.g., `https://app-name-production.up.railway.app`)
   - **Save this** - needed for frontend

---

## Part 3: Frontend Deployment (React + Netlify)

### Prerequisites
- GitHub account  
- Netlify account (free tier works)
- Backend URL from Part 2

### Step 1: Connect Repository to Netlify

1. **Sign in to Netlify**
   - Go to https://app.netlify.com
   - Sign in with GitHub

2. **Connect Repository**
   - Click "Add new site" → "Import an existing project"
   - Select "GitHub"
   - Authorize Netlify
   - Select your repository
   - Click "Install"

3. **Configure Build Settings**
   - Project name: `gesture-ui-builder` (or your choice)
   - **Base directory**: `client`
     > ⚠️ **Important:** Setting `client` as the base directory means Netlify
     > treats that folder as the repository root for the build. Configuration
     > files such as `netlify.toml` must therefore reside in `client/` as
     > well. A copy of the root `netlify.toml` has already been placed there to
     > ensure redirects/headers are applied correctly.
   - **Build command**: `npm install && npm run build`
   - **Publish directory**: `client/dist`
   - Click "Deploy"

### Step 2: Set Environment Variables

1. **Go to Site Settings**
   - In Netlify dashboard: Settings → Environment
   - Click "Add a variable" or "Import from .env"

2. **Add Frontend Environment Variables**
   ```
   VITE_API_URL = https://your-backend-url:port/api
   ```
   Replace with your actual backend URL from Part 2 (e.g., `https://app-production.up.railway.app/api`)

3. **Save and Redeploy**
   - Go to Deployments
   - Click "Trigger deploy" → "Deploy site"

### Step 3: Verify Deployment

1. **Check Frontend**
   - Netlify will show your site URL
   - Visit the site and verify layout loads

2. **Check API Connectivity**
   - Open browser DevTools (F12)
   - Go to Networks tab
   - Test any gesture detection or API call
   - Verify API requests go to your backend URL

---

## Part 4: Using Netlify Functions (Alternative)

If you prefer to keep everything on Netlify, you can convert the Express app to Netlify Functions:

### Prerequisites
- Create `netlify/functions/` directory
- Install: `npm install -D netlify-cli @netlify/functions`

### Convert Routes to Functions

```javascript
// netlify/functions/api.js
import express from 'express';
import serverless from 'serverless-http';
import authRoutes from '../../server/routes/authRoutes.js';
// ... import other routes

const app = express();
// ... setup middleware and routes

export const handler = serverless(app);
```

### Update netlify.toml

```toml
[build]
  command = "cd client && npm install && npm run build && cd ../server && npm install"
  publish = "client/dist"
  functions = "netlify/functions"

[dev]
  command = "cd client && npm run dev"
  port = 3000

[[redirects]]
  from = "/*"
  to = "/index.html"
  status = 200
  condition = "!Path(/api*)"

[[redirects]]
  from = "/api/*"
  to = "/.netlify/functions/api/:splat"
  status = 200
```

**Note**: Netlify Functions have limitations (10s timeout, cold starts). For long-running tasks, use option in Part 2.

---

## Complete Deployment Checklist

### Before Deploying
- [ ] Database service selected and provisioned
- [ ] DATABASE_URL saved
- [ ] GitHub repository created
- [ ] Repository has `client/` and `server/` directories

### Frontend (Netlify)
- [ ] GitHub connected to Netlify
- [ ] Build settings configured (base: `client`, publish: `client/dist`)
- [ ] VITE_API_URL environment variable set
- [ ] Site deployed successfully
- [ ] Frontend accessible at Netlify URL

### Backend (Railway/Render)
- [ ] Backend service created
- [ ] Environment variables configured (DATABASE_URL, JWT_SECRET, etc.)
- [ ] Port configured (8000 for Railway by default)
- [ ] Auto-deployments enabled
- [ ] Backend URL obtained
- [ ] Database connection verified

### Integration Testing
- [ ] Update VITE_API_URL with correct backend URL
- [ ] Redeploy frontend
- [ ] Test API calls (Projects, Auth, Deploy)
- [ ] Verify gesture detection works
- [ ] Test user registration/login
- [ ] Test project creation and saving
- [ ] Test code generation

---

## Quick Reference URLs

After deployment, your URLs will be similar to:

```
Frontend (Netlify):  https://your-site-name.netlify.app
Backend (Railway):   https://app-name-production.up.railway.app
Database:            postgresql://user:pass@host:5432/dbname
API Endpoint:        https://app-name-production.up.railway.app/api
```

---

## Environment Variables Summary

### Backend (.env)
```env
DATABASE_URL=postgresql://user:pass@host:5432/dbname
JWT_SECRET=<32-character-random-string>
NODE_ENV=production
PORT=8000
NETLIFY_API_TOKEN=your-token-for-deployments
```

### Frontend (.env - Set in Netlify)
```env
VITE_API_URL=https://your-backend-url/api
```

---

## Troubleshooting

### "Cannot connect to API"
- Verify VITE_API_URL in Netlify environment variables
- Check backend service is running
- Verify database connection in backend
- Check CORS is enabled in backend

### "Database connection failed"
- Verify DATABASE_URL is correct
- Check PostgreSQL service is running
- Ensure firewall allows connection
- Test connection locally first

### "Build fails on Netlify"
- Check build command: `npm install && npm run build`
- Verify `client/dist` folder is created
- Check Node.js version (should be 18+)
- Review build logs in Netlify dashboard

### "Gesture detection not working"
- Verify webcam permissions granted
- Check browser console for errors
- Ensure API backend is accessible
- Verify MediaPipe dependencies loaded

---

## Security Checklist

- [ ] JWT_SECRET changed from example value
- [ ] DATABASE_URL uses strong password
- [ ] No secrets in GitHub (use .gitignore)
- [ ] Netlify API token stored securely
- [ ] CORS configured for your domain
- [ ] HTTPS enabled (Netlify does automatically)
- [ ] Database backups enabled (Railway/Supabase)

---

## Next Steps

1. **Choose database provider** (Railway, Supabase, or Render)
2. **Set up backend** on chosen platform
3. **Configure environment variables**
4. **Connect frontend to Netlify**
5. **Test all features** end-to-end
6. **Monitor deployments** in both Netlify and backend provider dashboards

---

## Support Resources

- **Netlify Docs**: https://docs.netlify.com
- **Railway Docs**: https://docs.railway.app
- **Supabase Docs**: https://supabase.com/docs
- **PostgreSQL Docs**: https://www.postgresql.org/docs
- **Express.js Docs**: https://expressjs.com
- **Prisma Docs**: https://www.prisma.io/docs

---

**Status**: Ready to Deploy ✅  
**Last Updated**: March 6, 2026  
**Version**: 1.0
