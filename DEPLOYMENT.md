# Deployment Guide

## Quick Start

1. **Install dependencies**: `npm install`
2. **Start dev server**: `npm run dev`
3. **Build for production**: `npm run build`

## Git Setup (When Git is Available)

### Initial Setup

```bash
# Initialize repository
git init

# Add all files
git add .

# Create initial commit
git commit -m "Initial commit: We Act Together NGO website"

# Add remote (replace with your repository URL)
git remote add origin https://github.com/yourusername/weacttogether.git

# Push to main branch
git branch -M main
git push -u origin main
```

### Future Updates

```bash
# Stage changes
git add .

# Commit changes
git commit -m "Description of changes"

# Push to repository
git push
```

## Deployment Platforms

### Netlify

1. **Via Netlify Dashboard**:
   - Sign up/login to Netlify
   - Click "New site from Git"
   - Connect your GitHub repository
   - Build settings:
     - Build command: `npm run build`
     - Publish directory: `dist`
   - Click "Deploy site"

2. **Via Netlify CLI**:
   ```bash
   npm install -g netlify-cli
   netlify login
   netlify init
   netlify deploy --prod
   ```

### Vercel

1. **Via Vercel Dashboard**:
   - Sign up/login to Vercel
   - Click "New Project"
   - Import your GitHub repository
   - Vercel auto-detects Vite settings
   - Click "Deploy"

2. **Via Vercel CLI**:
   ```bash
   npm install -g vercel
   vercel
   vercel --prod
   ```

### GitHub Pages

1. **Update vite.config.js**:
   ```javascript
   import { defineConfig } from 'vite'
   import react from '@vitejs/plugin-react'

   export default defineConfig({
     plugins: [react()],
     base: '/your-repo-name/', // Replace with your repository name
   })
   ```

2. **Install gh-pages**:
   ```bash
   npm install --save-dev gh-pages
   ```

3. **Add to package.json**:
   ```json
   {
     "scripts": {
       "predeploy": "npm run build",
       "deploy": "gh-pages -d dist"
     }
   }
   ```

4. **Deploy**:
   ```bash
   npm run deploy
   ```

### AWS S3 + CloudFront

1. **Build the project**:
   ```bash
   npm run build
   ```

2. **Upload to S3**:
   - Create an S3 bucket
   - Enable static website hosting
   - Upload contents of `dist` folder
   - Set bucket policy for public read access

3. **Optional: CloudFront**:
   - Create CloudFront distribution
   - Point to S3 bucket
   - Use CloudFront URL for faster global access

## Environment Variables

If you need environment variables:

1. Create `.env` file:
   ```
   VITE_API_URL=https://api.example.com
   VITE_CONTACT_EMAIL=info@weacttogether.org
   ```

2. Access in code:
   ```javascript
   const apiUrl = import.meta.env.VITE_API_URL;
   ```

3. **Important**: Only variables prefixed with `VITE_` are exposed to the client.

## Custom Domain

### Netlify
1. Go to Site settings → Domain management
2. Add custom domain
3. Follow DNS configuration instructions

### Vercel
1. Go to Project settings → Domains
2. Add your domain
3. Configure DNS as instructed

### GitHub Pages
1. Add `CNAME` file in `public/` folder with your domain
2. Configure DNS with your domain provider

## Post-Deployment Checklist

- [ ] Test all pages load correctly
- [ ] Verify images display properly
- [ ] Test dark/light mode toggle
- [ ] Check mobile responsiveness
- [ ] Test contact form (if backend is set up)
- [ ] Verify all links work
- [ ] Check page load speed
- [ ] Test on different browsers
- [ ] Verify SEO meta tags (if added)

## Performance Optimization

1. **Image Optimization**:
   - Use WebP format where possible
   - Compress images before uploading
   - Use appropriate image sizes

2. **Code Splitting**:
   - Already handled by React Router
   - Consider lazy loading for heavy components

3. **Caching**:
   - Set appropriate cache headers
   - Use CDN for static assets

## Monitoring

Consider adding:
- Google Analytics
- Error tracking (Sentry)
- Performance monitoring
- Uptime monitoring

## Support

For deployment issues, check:
- Platform-specific documentation
- Build logs in deployment dashboard
- Browser console for runtime errors
- Network tab for failed requests

