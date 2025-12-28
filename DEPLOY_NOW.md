# Deploy Your Website - Quick Guide

Your code is on GitHub! Now let's make it live on the web.

## 🚀 Option 1: Netlify (Recommended - Easiest)

### Steps:

1. **Go to Netlify:**
   - Visit: https://app.netlify.com
   - Click "Sign up" or "Log in"
   - Choose "Continue with GitHub"

2. **Import Your Repository:**
   - Click "Add new site" → "Import an existing project"
   - Click "Deploy with GitHub"
   - Authorize Netlify to access your GitHub account
   - Select repository: **we_act_together**

3. **Build Settings (Auto-detected):**
   - Build command: `npm run build`
   - Publish directory: `dist`
   - Click "Deploy site"

4. **Wait 1-2 minutes** - Your site will be live!

5. **Your site URL will be:**
   - `https://random-name-123.netlify.app` (you can customize this)

### Benefits:
- ✅ Automatic deployments when you push to GitHub
- ✅ Free HTTPS
- ✅ Fast CDN
- ✅ Easy custom domain setup

---

## 🚀 Option 2: Vercel (Also Great)

### Steps:

1. **Go to Vercel:**
   - Visit: https://vercel.com
   - Click "Sign up" or "Log in"
   - Choose "Continue with GitHub"

2. **Import Your Repository:**
   - Click "Add New Project"
   - Select repository: **we_act_together**
   - Vercel auto-detects Vite settings

3. **Click "Deploy"**
   - No configuration needed!

4. **Your site URL will be:**
   - `https://we-act-together.vercel.app`

### Benefits:
- ✅ Zero configuration
- ✅ Automatic deployments
- ✅ Free HTTPS
- ✅ Great performance

---

## 🚀 Option 3: GitHub Pages

### Steps:

1. **Update vite.config.js** (I'll do this for you):
   - Add base path: `/we_act_together/`

2. **Rebuild and Push:**
   ```bash
   npm run build
   git add .
   git commit -m "Configure for GitHub Pages"
   git push
   ```

3. **Enable GitHub Pages:**
   - Go to: https://github.com/weacttogetherngo/we_act_together/settings/pages
   - Under "Source", select:
     - Branch: `main`
     - Folder: `/ (root)`
   - Click "Save"

4. **Wait a few minutes**, then visit:
   - `https://weacttogetherngo.github.io/we_act_together/`

---

## 📝 Recommended: Netlify or Vercel

Both are excellent choices:
- **Netlify**: Better for static sites, great dashboard
- **Vercel**: Faster setup, great for React apps

Both will automatically deploy when you push changes to GitHub!

---

## 🎯 After Deployment

1. **Test your site:**
   - Check all pages load correctly
   - Test dark/light mode
   - Verify images display
   - Test on mobile

2. **Custom Domain (Optional):**
   - **Netlify**: Settings → Domain management → Add custom domain
   - **Vercel**: Settings → Domains → Add domain

3. **Future Updates:**
   - Just push to GitHub: `git push`
   - Deployment happens automatically!

---

## 🆘 Need Help?

- **Netlify Docs**: https://docs.netlify.com
- **Vercel Docs**: https://vercel.com/docs
- **GitHub Pages Docs**: https://docs.github.com/pages

---

**Ready to deploy? Choose Netlify or Vercel - both are free and easy!**

