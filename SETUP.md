# Setup Guide for We Act Together Website

## Initial Setup

1. **Install Dependencies**
   ```bash
   npm install
   ```

2. **Start Development Server**
   ```bash
   npm run dev
   ```

3. **Open Browser**
   Navigate to `http://localhost:5173`

## Adding Images

### Option 1: Use Placeholder Images (For Development)

The website is configured to use placeholder images from placeholder services. You can replace them later with actual images.

### Option 2: Add Your Own Images

1. **Create Image Directories** (if not already created):
   - `public/images/programs/`
   - `public/images/gallery/`
   - `public/images/backgrounds/`

2. **Add Images**:
   - Place your images in the appropriate directories
   - Recommended formats: WebP, JPG, PNG
   - Recommended size: < 500KB per image

3. **Update Image Paths**:
   - Edit `src/data/images.json` with your image paths
   - Example: `/images/programs/health.jpg`

4. **Logo**:
   - Add your logo as `public/images/logo.png`
   - Recommended size: 200x200px or higher

## Git Setup (If Git is Installed)

1. **Initialize Git Repository**:
   ```bash
   git init
   ```

2. **Add All Files**:
   ```bash
   git add .
   ```

3. **Create Initial Commit**:
   ```bash
   git commit -m "Initial commit: We Act Together NGO website"
   ```

4. **Create GitHub Repository**:
   - Go to GitHub and create a new repository
   - Don't initialize with README (we already have one)

5. **Connect and Push**:
   ```bash
   git remote add origin https://github.com/yourusername/weacttogether.git
   git branch -M main
   git push -u origin main
   ```

## Customization

### Update Contact Information

Edit `src/data/content.json`:
```json
{
  "contact": {
    "email": "your-email@example.com",
    "phone": "+91-XXXXXXXXXX",
    "address": "Your Address"
  }
}
```

### Update Social Media Links

Edit `src/components/Footer.jsx` and update the social media links in the `social-links` section.

### Change Colors

Edit `src/styles/theme.css` and modify the CSS variables:
- `--color-primary`: Main brand color (Dark Teal/Blue)
- `--color-secondary`: Accent color (Vibrant Green)

## Building for Production

```bash
npm run build
```

The `dist` folder will contain the production-ready files.

## Deployment Options

### Netlify
1. Push code to GitHub
2. Connect repository to Netlify
3. Build command: `npm run build`
4. Publish directory: `dist`

### Vercel
1. Push code to GitHub
2. Import project in Vercel
3. Vercel will auto-detect Vite settings

### GitHub Pages
1. Update `vite.config.js`:
   ```javascript
   export default {
     base: '/your-repo-name/',
     // ...
   }
   ```
2. Build and push `dist` folder to `gh-pages` branch

## Troubleshooting

### Images Not Loading
- Check that images are in `public/images/` directory
- Verify paths in `src/data/images.json` start with `/images/`
- Check browser console for 404 errors

### Theme Not Working
- Clear browser cache
- Check browser console for errors
- Verify `ThemeContext` is properly imported in `App.jsx`

### Build Errors
- Run `npm install` to ensure all dependencies are installed
- Check for any console errors
- Verify all imports are correct

## Next Steps

1. Add your actual images
2. Update contact information
3. Customize content as needed
4. Test on different devices
5. Deploy to your hosting platform

