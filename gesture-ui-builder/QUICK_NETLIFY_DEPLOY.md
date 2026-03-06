# ⚡ Netlify Deployment - Quick Start (5 Minutes)

**TL;DR**: Deploy your project to Netlify in 5 minutes following these exact steps.

---

## Prerequisites ✅

- [ ] Project pushed to GitHub
- [ ] GitHub account  
- [ ] Netlify account (free, from https://netlify.com)
- [ ] Railway account (free, from https://railway.app) OR Supabase/Render

---

## Step 1: Set Up Backend Database (2 minutes)

### Railway (Recommended)

1. Go to **https://railway.app**
2. Sign up with GitHub
3. Click **"New Project"**
4. Click **"Provision PostgreSQL"**
5. Wait 1-2 minutes
6. Click PostgreSQL plugin
7. Click **"Connect"** tab
8. **Copy the DATABASE_URL**
9. **Save it somewhere safe** ⭐

---

## Step 2: Deploy Backend to Railway (2 minutes)

1. In Railway project, click **"New"** (top right)
2. Click **"GitHub Repo"**
3. Select your repository  
4. **Root directory**: `server`
5. Click **"Deploy Now"**
6. Wait for build (~3 minutes)

### Configure Variables
1. Click the deployed service
2. Go to **"Variables"** tab
3. Add these variables:
   ```
   DATABASE_URL = [Paste from Step 1]
   JWT_SECRET = abc123xyz456abc123xyz456abc123xyz456abc1
   NODE_ENV = production
   PORT = 8000
   ```
4. Click **"Save"**

### Get Your Backend URL
1. Go to **"Settings"** → **"Domains"**
2. Copy the URL (looks like `https://app-prod-xxxx.up.railway.app`)
3. **Add `/api` at the end** - this is your `VITE_API_URL`
4. **Save it** ⭐

---

## Step 3: Deploy Frontend to Netlify (1-2 minutes)

1. Go to **https://app.netlify.com**
2. Sign in with GitHub
3. Click **"Add new site"** → **"Import an existing project"**
4. Click **"GitHub"** authority
5. Authorize Netlify
6. **Select your repository**

### Configure Build Settings
1. **Base directory**: `client`
   > ⚠️ *Important:* when you set "Base directory" to `client`, Netlify treats
   > that folder as the repository root during the build. It will only read
   > configuration files (like `netlify.toml`) that live inside the base
   > directory. A copy of `netlify.toml` has been placed in `client/` for you.
2. **Build command**: `npm install && npm run build`
3. **Publish directory**: `client/dist`
4. **Click "Deploy"**
5. Wait for build (~2-3 minutes)

### Add Environment Variable
1. Click your site name in dashboard
2. **Settings** → **Environment**
3. Click **"Add a variable"**
4. **Key**: `VITE_API_URL`
5. **Value**: [Your Railway URL from Step 2] + `/api`
   - Example: `https://app-prod-xxxx.up.railway.app/api`
6. Click **"Save"**
7. Go to **"Deployments"** → **"Trigger deploy"** → **"Deploy site"**
8. Wait for redeploy (~2 minutes)

---

## Step 4: Verify Everything Works (1 minute)

1. Click your Netlify site URL
2. Your app should load! 🎉
3. **Test**:
   - Move your hand in front of camera
   - Try to create a project  
   - Check browser console (F12) for errors
   - Verify API calls show your Railway URL

---

## You're Done! 🚀

Your project is now live on Netlify with the backend on Railway!

**Your Live URLs:**
- **Frontend**: `https://your-site.netlify.app` (from Netlify)
- **Backend**: `https://app-prod-xxxx.up.railway.app` (from Railway)

---

## Troubleshooting

### "Cannot connect to API"
```
1. Check VITE_API_URL in Netlify → Settings → Environment
2. Verify it's correct: https://your-railway-url/api (with /api at end)
3. Redeploy Netlify site
4. Check if Railway service is running (green in dashboard)
```

### "Build failed on Netlify"
```
1. Check Netlify deploy logs
2. Ensure base directory is 'client'
3. Verify build command is correct
4. Check package.json in client exists
```

### "Database connection error on Railway"
```
1. Verify DATABASE_URL variable is set
2. Check PostgreSQL service exists in Railway
3. Restart the service
4. Check server logs
```

### "Feels slow / Cold starts"
```
This is normal on free tier. Cold starts take 10-30 seconds.
To fix: Upgrade to paid plan or switch to always-on service.
```

---

## Next Steps

1. ✅ Share your site URL
2. ✅ Customize domain (Netlify Settings → Domain management)
3. ✅ Enable auto-deploys (push to GitHub = auto-deploy)
4. ✅ Monitor both Netlify and Railway dashboards
5. ✅ Set up error monitoring (optional: Sentry, LogRocket)

---

## Full Documentation

Need more details? See:
- **NETLIFY_DEPLOYMENT.md** - Comprehensive guide
- **RAILWAY_DEPLOYMENT.md** - Advanced Railway setup
- **ENV_CONFIG.md** - Environment variables reference

---

**Total Time**: ~8-10 minutes ⏱️  
**Cost**: FREE (free tier of both Netlify & Railway)  
**Maintenance**: None (auto-deploys from GitHub)

✨ **You're officially deployed!**
