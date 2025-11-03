# Anubhav Dwivedi - Research Website

## Overview
Professional academic website showcasing research in hypersonics, plasma dynamics, and uncertainty quantification.

## Deployment Instructions

### GitHub Pages Deployment

1. **Create a new GitHub repository**
   - Name it `[your-username].github.io` for a user site, or any name for a project site

2. **Upload files**
   - Upload the `index.html` file
   - Upload all image files:
     - profile_new.png
     - research_pic1.png
     - research_pic2.png
     - research_pic3.png
     - research_transition.png
     - hypersonic_transitional_wakes.png
     - NASA_roughness_computations.png
     - purdue_collaboration.png
   - Upload your CV file as `CV_AD_Austin.pdf`

3. **Enable GitHub Pages**
   - Go to Settings → Pages
   - Select "Deploy from a branch"
   - Choose "main" branch and "/ (root)" folder
   - Click Save

4. **Access your site**
   - Your site will be available at:
     - `https://[your-username].github.io` (for user site)
     - `https://[your-username].github.io/[repository-name]` (for project site)

## Local Development

To test locally:
1. Open `index.html` in any web browser
2. Or use a simple HTTP server:
   ```bash
   python -m http.server 8000
   ```
   Then visit `http://localhost:8000`

## Customization

### Update Information
- Edit the header section in `index.html` to update personal information
- Replace image references with your actual image files
- Update the Google Scholar link with your profile URL

### Add New Publications
- Add new `<li>` elements in the publications section
- Follow the existing format for consistency

### Add News Items
- Add new `<div class="news-item">` blocks in the news section
- Keep the date format consistent

### Color Scheme
- Modify CSS variables in the `:root` section to change colors
- Current theme uses professional blue/gray palette

## Features

- **Responsive Design**: Works on all devices
- **Smooth Scrolling**: Navigation with smooth scroll to sections
- **Sticky Navigation**: Navigation bar stays visible while scrolling
- **Image Gallery**: Showcase research with captions
- **Professional Typography**: Clean, readable fonts
- **Fast Loading**: Pure HTML/CSS, no heavy frameworks

## Browser Compatibility

Works on all modern browsers:
- Chrome
- Firefox
- Safari
- Edge

## License

© 2025 Anubhav Dwivedi. All rights reserved.

## Contact

For questions or issues, contact: anubhavd [at] stanford [dot] edu