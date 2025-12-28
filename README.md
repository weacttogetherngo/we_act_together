# We Act Together - NGO Website

A modern, responsive website for We Act Together NGO built with React and Vite.

## Features

- 🎨 **Modern UI/UX** - Clean, professional design matching NGO standards
- 🌓 **Dark/Light Mode** - Theme toggle with system preference detection
- 📱 **Fully Responsive** - Mobile-first design that works on all devices
- 🎯 **Comprehensive Content** - Vision, Mission, Values, Objectives, and Programs
- 🖼️ **Image Management** - Structured image handling with JSON configuration
- ⚡ **Fast Performance** - Built with Vite for optimal loading speeds
- 🎨 **Brand Colors** - Uses logo colors (Dark Teal/Blue and Vibrant Green)

## Tech Stack

- **React 19** - UI library
- **React Router** - Navigation
- **Vite** - Build tool
- **CSS3** - Styling with CSS Variables for theming

## Project Structure

```
weActTogether/
├── public/
│   └── images/          # Static images
│       ├── programs/     # Program images
│       ├── gallery/      # Gallery images
│       └── backgrounds/ # Background images
├── src/
│   ├── components/      # Reusable components
│   │   ├── Header.jsx
│   │   ├── Footer.jsx
│   │   ├── Hero.jsx
│   │   ├── Programs.jsx
│   │   ├── Values.jsx
│   │   ├── Objectives.jsx
│   │   └── ThemeToggle.jsx
│   ├── pages/           # Page components
│   │   ├── Home.jsx
│   │   ├── About.jsx
│   │   ├── Programs.jsx
│   │   └── Contact.jsx
│   ├── contexts/        # React contexts
│   │   └── ThemeContext.jsx
│   ├── data/            # JSON data files
│   │   ├── content.json
│   │   └── images.json
│   ├── styles/          # Global styles
│   │   └── theme.css
│   ├── utils/           # Utility functions
│   │   └── imageLoader.js
│   ├── App.jsx
│   └── main.jsx
└── package.json
```

## Getting Started

### Prerequisites

- Node.js (v16 or higher)
- npm or yarn

### Installation

1. Clone the repository:
```bash
git clone <repository-url>
cd weActTogether
```

2. Install dependencies:
```bash
npm install
```

3. Start the development server:
```bash
npm run dev
```

4. Open your browser and visit `http://localhost:5173`

### Build for Production

```bash
npm run build
```

The built files will be in the `dist` directory.

### Preview Production Build

```bash
npm run preview
```

## Adding Images

1. Place images in the `public/images/` directory structure:
   - `public/images/programs/` - Program images
   - `public/images/gallery/` - Gallery images
   - `public/images/backgrounds/` - Background images

2. Update `src/data/images.json` with the correct image paths.

## Customization

### Colors

Colors are defined in `src/styles/theme.css` using CSS variables. The main colors are:
- Primary: `#1a5f6f` (Dark Teal/Blue)
- Secondary: `#4caf50` (Vibrant Green)

### Content

Edit `src/data/content.json` to update:
- Organization information
- Vision and Mission
- Values
- Objectives
- Programs
- Contact information

## Deployment

### GitHub Pages

1. Update `vite.config.js` with your repository name:
```javascript
export default {
  base: '/your-repo-name/',
  // ... other config
}
```

2. Build and deploy:
```bash
npm run build
# Deploy dist folder to GitHub Pages
```

### Other Platforms

The built `dist` folder can be deployed to:
- Netlify
- Vercel
- AWS S3
- Any static hosting service

## Contributing

1. Fork the repository
2. Create a feature branch
3. Make your changes
4. Submit a pull request

## License

This project is created for We Act Together NGO.

## Contact

For questions or support, please contact: info@weacttogether.org

---

**We Act Together** - Uplift. Sustain. Empower.
