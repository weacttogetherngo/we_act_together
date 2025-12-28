# Step-by-Step Git Deployment Guide

This guide will walk you through deploying your We Act Together website using Git and GitHub.

---

## 📋 Prerequisites

### Step 1: Install Git

1. **Download Git for Windows:**
   - Go to: https://git-scm.com/download/win
   - Download the installer
   - Run the installer with default settings (just click "Next" through all steps)

2. **Verify Installation:**
   - Close and reopen your terminal/PowerShell
   - Run: `git --version`
   - You should see something like: `git version 2.x.x`

---

## 🚀 Deployment Steps

### Step 2: Create a GitHub Account

1. Go to: https://github.com
2. Click "Sign up"
3. Create your account (it's free!)

### Step 3: Create a New Repository on GitHub

1. After logging in, click the **"+"** icon in the top right
2. Select **"New repository"**
3. Fill in:
   - **Repository name**: `weacttogether` (or any name you prefer)
   - **Description**: "We Act Together NGO Website"
   - **Visibility**: Choose **Public** (required for free GitHub Pages)
   - **DO NOT** check "Initialize with README" (we already have files)
4. Click **"Create repository"**

### Step 4: Initialize Git in Your Project

Open PowerShell/Terminal in your project folder and run:

```bash
# Initialize Git repository
git init

# Add all files
git add .

# Create your first commit
git commit -m "Initial commit: We Act Together NGO website"
```

### Step 5: Connect to GitHub Repository

1. **Copy your repository URL** from GitHub (it looks like: `https://github.com/yourusername/weacttogether.git`)

2. **Add the remote repository:**
   ```bash
   git remote add origin https://github.com/yourusername/weacttogether.git
   ```

3. **Rename branch to main:**
   ```bash
   git branch -M main
   ```

4. **Push your code:**
   ```bash
   git push -u origin main
   ```
   
   - You'll be prompted for your GitHub username and password
   - **Note**: For password, use a **Personal Access Token** (see Step 6 below)

### Step 6: Create GitHub Personal Access Token

GitHub requires a token instead of password:

1. Go to: https://github.com/settings/tokens
2. Click **"Generate new token"** → **"Generate new token (classic)"**
3. Give it a name: "We Act Together Deployment"
4. Select scopes: Check **"repo"** (this gives full repository access)
5. Click **"Generate token"**
6. **COPY THE TOKEN** (you won't see it again!)
7. Use this token as your password when pushing

---

## 🌐 Deploy to GitHub Pages

### Option A: GitHub Pages (Free Hosting)

1. **Update vite.config.js** for GitHub Pages:
   - The base path should match your repository name
   - Example: If repo is `weacttogether`, base should be `/weacttogether/`

2. **Go to your GitHub repository**
3. Click **"Settings"** tab
4. Scroll down to **"Pages"** in the left sidebar
5. Under **"Source"**, select:
   - Branch: **main**
   - Folder: **/ (root)**
6. Click **"Save"**
7. Wait 1-2 minutes, then visit: `https://yourusername.github.io/weacttogether/`

**Important**: You need to configure the base path in vite.config.js first!

### Option B: Netlify (Recommended - Better Performance)

1. Go to: https://app.netlify.com
2. Sign up/Login with your GitHub account
3. Click **"Add new site"** → **"Import an existing project"**
4. Click **"Deploy with GitHub"**
5. Authorize Netlify to access your repositories
6. Select your `weacttogether` repository
7. Build settings (auto-detected):
   - **Build command**: `npm run build`
   - **Publish directory**: `dist`
8. Click **"Deploy site"**
9. Your site will be live in 1-2 minutes at: `https://random-name-123.netlify.app`

### Option C: Vercel (Also Great)

1. Go to: https://vercel.com
2. Sign up/Login with your GitHub account
3. Click **"Add New Project"**
4. Import your `weacttogether` repository
5. Vercel auto-detects Vite settings
6. Click **"Deploy"**
7. Your site will be live at: `https://weacttogether.vercel.app`

---

## 🔄 Updating Your Website

After making changes to your code:

```bash
# Build the project
npm run build

# Add changes
git add .

# Commit changes
git commit -m "Description of your changes"

# Push to GitHub
git push
```

**Note**: 
- For **GitHub Pages**: Changes deploy automatically (may take a few minutes)
- For **Netlify/Vercel**: Changes deploy automatically when you push to GitHub

---

## 📝 Quick Reference Commands

```bash
# Initialize Git (first time only)
git init
git add .
git commit -m "Initial commit"

# Connect to GitHub (first time only)
git remote add origin https://github.com/yourusername/weacttogether.git
git branch -M main
git push -u origin main

# For future updates
git add .
git commit -m "Your commit message"
git push
```

---

## 🎯 Recommended: Netlify or Vercel

**Why Netlify/Vercel over GitHub Pages?**
- ✅ Faster deployment
- ✅ Better performance (CDN)
- ✅ Automatic HTTPS
- ✅ Custom domains easier to set up
- ✅ Better for React/Vite apps

**GitHub Pages is still great** if you want everything in one place!

---

## ❓ Troubleshooting

### "Git is not recognized"
- Make sure Git is installed
- Close and reopen your terminal

### "Authentication failed"
- Use Personal Access Token instead of password
- Make sure token has "repo" scope

### "Repository not found"
- Check repository name matches
- Make sure repository is public (for GitHub Pages)

### Site shows 404
- For GitHub Pages: Check base path in vite.config.js matches repo name
- Wait a few minutes for deployment to complete

---

## 🎉 You're Done!

Once deployed, you'll have a live website that you can share with the world!

