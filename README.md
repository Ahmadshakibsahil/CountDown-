# Event Countdown Timer

A beautiful, responsive countdown timer for events with both simple HTML/CSS/JS and React versions.

## Features

- ⏰ Real-time countdown with days, hours, minutes, and seconds
- 🎨 Modern glassmorphism design with animations
- 💾 Local storage to persist events
- 🎉 Confetti celebration when countdown completes
- 📱 Fully responsive design
- ⌨️ Keyboard support (Enter key)
- 🎯 Input validation for future dates only

## Versions

### 1. Simple Version (HTML/CSS/JS)
Located in `simple-version/` folder
- No build process required
- Can be deployed directly to GitHub Pages
- Pure vanilla JavaScript

### 2. React Version
Located in `react-version/countdown-app/` folder
- TypeScript support
- Modern React hooks
- Can be deployed to GitHub Pages or any hosting service

## Quick Start

### Simple Version
1. Navigate to `simple-version/`
2. Open `index.html` in your browser
3. Or serve with a local server:
   ```bash
   cd simple-version
   python -m http.server 8000
   # or
   npx serve .
   ```

### React Version
1. Navigate to `react-version/countdown-app/`
2. Install dependencies:
   ```bash
   npm install
   ```
3. Start development server:
   ```bash
   npm start
   ```
4. Build for production:
   ```bash
   npm run build
   ```

## Deployment to GitHub Pages

### Simple Version
1. Create a new GitHub repository
2. Upload the contents of `simple-version/` to the repository
3. Go to Settings > Pages
4. Select "Deploy from a branch"
5. Choose "main" branch and "/ (root)" folder
6. Your site will be available at `https://yourusername.github.io/repository-name`

### React Version
1. Create a new GitHub repository
2. Navigate to `react-version/countdown-app/`
3. Add to package.json:
   ```json
   {
     "homepage": "https://yourusername.github.io/repository-name",
     "scripts": {
       "predeploy": "npm run build",
       "deploy": "gh-pages -d build"
     }
   }
   ```
4. Install gh-pages:
   ```bash
   npm install --save-dev gh-pages
   ```
5. Deploy:
   ```bash
   npm run deploy
   ```

## Usage

1. Enter an event name (e.g., "New Year's Eve")
2. Select a date and time for your event
3. Click "Set Event" or press Enter
4. The countdown will start immediately
5. Your event will be saved and persist between browser sessions
6. When the countdown reaches zero, you'll see a confetti celebration!

## Customization

### Colors
Edit the CSS variables in `style.css`:
```css
:root {
  --primary-gradient: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
  --button-gradient: linear-gradient(45deg, #ff6b6b, #ee5a24);
}
```

### Font
Change the Google Fonts import in the HTML head:
```html
<link href="https://fonts.googleapis.com/css2?family=YourFont:wght@400;700;900&display=swap" rel="stylesheet">
```

### Animations
Modify the CSS animations in the `@keyframes` sections.

## Browser Support

- Chrome 60+
- Firefox 55+
- Safari 12+
- Edge 79+

## License

MIT License - feel free to use this project for personal or commercial purposes.

## Contributing

1. Fork the repository
2. Create a feature branch
3. Make your changes
4. Submit a pull request

## Support

If you have any questions or issues, please open an issue on GitHub. 