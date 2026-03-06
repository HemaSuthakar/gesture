# Railway Deployment Configuration for Gesture UI Builder Backend

This file documents Railway-specific deployment for the Express backend.

## Quick Deployment Steps

### 1. Create Railway Account
- Go to https://railway.app
- Sign up with GitHub
- Authorize Railway access to your repositories

### 2. Deploy Backend Service
```bash
# In your project root
railway login
railway init --name gesture-ui-builder-backend
```

Or through Railway dashboard:
1. Click "New Project"
2. Select "Deploy from GitHub repo"
3. Choose your repository
4. Set root directory to: `server`
5. Click "Deploy"

### 3. Configure Environment Variables

In Railway dashboard, click your service and go to "Variables" tab:

```
DATABASE_URL=postgresql://[user]:[password]@[host]:5432/[database]
JWT_SECRET=[generate-random-32-char-string]
NODE_ENV=production
PORT=8000
NETLIFY_API_TOKEN=[your-netlify-token]
```

**Generate secure JWT_SECRET:**
```bash
# Linux/Mac
openssl rand -base64 32

# Windows PowerShell
[Convert]::ToBase64String((1..32 | ForEach-Object { Get-Random -Maximum 256 }))
```

### 4. Enable PostgreSQL (Optional - if needed)
- Click "New" in your Railway project
- Add "PostgreSQL" plugin
- Get DATABASE_URL and add to service variables

### 5. Get Deployment URL
- Go to "Settings" → "Domains"
- Copy your public URL
- Use format: `https://[your-domain]/api` for frontend

## Railway.json Configuration (Optional)

Create `railway.json` in root directory:

```json
{
  "$schema": "https://railway.app/json-schema/railway.schema.json",
  "build": {
    "builder": "nixpacks",
    "buildCommand": "cd server && npm install"
  },
  "deploy": {
    "startCommand": "cd server && npm start",
    "restartPolicyType": "on_failure",
    "restartPolicyMaxRetries": 5
  }
}
```

## Production Checklist for Railway

- [ ] PostgreSQL service provisioned
- [ ] DATABASE_URL configured
- [ ] JWT_SECRET set (not default value)
- [ ] NODE_ENV=production
- [ ] Auto-deployments enabled
- [ ] Domain configured
- [ ] Logs accessible
- [ ] Health check passing (/api/health)

## Monitoring & Logs

In Railway dashboard:
- **Deployments**: View all deployment history
- **Logs**: Real-time server logs
- **Metrics**: CPU, Memory, Network usage
- **Health**: Service status monitoring

## Scaling (Railway Pro)

For higher traffic:
1. Go to "Settings" → "Plan"
2. Upgrade to Railway Pro
3. Enable "Automatic deployments"
4. Configure resource limits as needed

## Cost Estimation

Railway free tier includes:
- $5/month credit (approximately)
- PostgreSQL database included
- Enough for small to medium projects

## Troubleshooting

### Build Fails
- Check logs in Railway dashboard
- Verify `server/package.json` exists
- Ensure Node.js version compatible

### Database Connection Error
- Verify DATABASE_URL format
- Check PostgreSQL service is running
- Ensure firewall allows connection from Railway

### Service Won't Start
- Check logs for errors
- Verify start command in package.json
- Check PORT environment variable

### Deployment Takes Too Long
- Check build logs
- Verify npm install completes
- Increase timeout if needed

## Additional Resources

- Railway Docs: https://docs.railway.app
- Railway Community: https://railway.app/support
- Github Integration: https://docs.railway.app/guides/github
- Environment Variables Guide: https://docs.railway.app/develop/variables

---

**Alternative Deployment Options:**
- **Render**: https://render.com (Similar to Railway, free tier available)
- **Fly.io**: https://fly.io (Global deployment)
- **Supabase**: https://supabase.com (Full stack with PostgreSQL)
- **AWS**: Elastic Beanstalk or EC2 (More complex)

---

**Status**: Ready for Production ✅  
**Last Updated**: March 6, 2026  
**Version**: 1.0
