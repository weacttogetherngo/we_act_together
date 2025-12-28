# Push to GitHub Repository - Quick Guide

Your repository URL: **https://github.com/weacttogetherngo/we_act_together.git**

## Step 1: Install Git (Required First)

1. **Download Git for Windows:**
   - Go to: https://git-scm.com/download/win
   - Download and run the installer
   - Use default settings (just click "Next" through all steps)

2. **After installation:**
   - **Close and reopen** your PowerShell/terminal
   - Verify installation: `git --version`

---

## Step 2: Initialize and Push Your Code

Once Git is installed, run these commands **one by one** in PowerShell:

```powershell
# 1. Initialize Git repository
git init

# 2. Add all files
git add .

# 3. Create initial commit
git commit -m "Initial commit: We Act Together NGO website"

# 4. Add your GitHub repository as remote
git remote add origin https://github.com/weacttogetherngo/we_act_together.git

# 5. Rename branch to main
git branch -M main

# 6. Push to GitHub
git push -u origin main
```

---

## Step 3: Authentication

When you run `git push`, you'll be prompted for:
- **Username**: `weacttogetherngo`
- **Password**: Use a **Personal Access Token** (not your GitHub password)

### Create Personal Access Token:

1. Go to: https://github.com/settings/tokens
2. Click **"Generate new token"** → **"Generate new token (classic)"**
3. Name it: "We Act Together Deployment"
4. Select scope: Check **"repo"** (full repository access)
5. Click **"Generate token"**
6. **COPY THE TOKEN** (you won't see it again!)
7. Use this token as your password when pushing

---

## Step 4: Verify

After pushing, check your repository:
- Go to: https://github.com/weacttogetherngo/we_act_together
- You should see all your files!

---

## Step 5: Deploy Your Website

### Option A: Netlify (Recommended - Easiest)

1. Go to: https://app.netlify.com
2. Sign up/Login with your GitHub account
3. Click **"Add new site"** → **"Import an existing project"**
4. Click **"Deploy with GitHub"**
5. Authorize Netlify
6. Select repository: **we_act_together**
7. Build settings (auto-detected):
   - Build command: `npm run build`
   - Publish directory: `dist`
8. Click **"Deploy site"**
9. Your site will be live in 1-2 minutes!

### Option B: Vercel

1. Go to: https://vercel.com
2. Sign up/Login with GitHub
3. Click **"Add New Project"**
4. Import **we_act_together** repository
5. Click **"Deploy"** (auto-detects Vite settings)
6. Done!

### Option C: GitHub Pages

1. In your repository, go to **Settings** → **Pages**
2. Under **Source**, select:
   - Branch: **main**
   - Folder: **/ (root)**
3. **Important**: Update `vite.config.js` first (see below)

**For GitHub Pages, update vite.config.js:**
```javascript
import { defineConfig } from 'vite'
import react from '@vitejs/plugin-react'

export default defineConfig({
  plugins: [react()],
  base: '/we_act_together/', // Add this line
})
```

Then rebuild and push:
```powershell
npm run build
git add .
git commit -m "Configure for GitHub Pages"
git push
```

---

## Future Updates

After making changes:

```powershell
# Build the project
npm run build

# Add, commit, and push
git add .
git commit -m "Description of changes"
git push
```

Netlify/Vercel will automatically redeploy when you push!

---

## Quick Reference

**Repository URL:** https://github.com/weacttogetherngo/we_act_together.git

**Commands to run (after Git is installed):**
```powershell
git init
git add .
git commit -m "Initial commit: We Act Together NGO website"
git remote add origin https://github.com/weacttogetherngo/we_act_together.git
git branch -M main
git push -u origin main
```

