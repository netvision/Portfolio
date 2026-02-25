# NetVision Website

Professional portfolio website for NetVision - Web Development & Digital Solutions

## 🚀 Quick Start

### Local Development

1. **Open the website locally:**
   ```bash
   # Simple method - open directly in browser
   open index.html
   
   # Or use a local server
   npx serve .
   # or
   python3 -m http.server 8000
   ```

2. **Access at:** `http://localhost:8000` (or port shown by your server)

## 📁 Project Structure

```
netserve-website/
├── index.html          # Main HTML file
├── css/
│   └── style.css       # All styles
├── js/
│   └── main.js         # JavaScript functionality
├── images/             # (Optional) Add your images here
└── README.md           # This file
```

## 🎨 Customization

### Update Contact Information

Edit `index.html` and find the contact section:

```html
<!-- Update these values -->
<p>hello@netserve.in</p>
<p>support@netserve.in</p>
<p>+91 XXXXX XXXXX</p>
```

### Update Social Links

Find the `.social-links` section and add your profiles:

```html
<a href="https://linkedin.com/in/yourprofile" class="social-link">
    <i class="fab fa-linkedin"></i>
</a>
<a href="https://github.com/yourusername" class="social-link">
    <i class="fab fa-github"></i>
</a>
```

### Add Your Portfolio Projects

In the portfolio section, duplicate and customize project cards:

```html
<div class="portfolio-item" data-category="web">
    <div class="portfolio-image">
        <div class="portfolio-placeholder">
            <i class="fas fa-your-icon"></i>
        </div>
        <div class="portfolio-overlay">
            <h4>Project Name</h4>
            <p>Project description</p>
            <div class="portfolio-tags">
                <span>Tech1</span>
                <span>Tech2</span>
            </div>
            <a href="#contact" class="btn btn-sm">View Project</a>
        </div>
    </div>
</div>
```

### Change Colors

Edit CSS variables in `css/style.css`:

```css
:root {
    --primary: #4f46e5;      /* Main brand color */
    --primary-dark: #4338ca;
    --secondary: #06b6d4;    /* Accent color */
    --accent: #f59e0b;       /* Highlight color */
}
```

## 🌐 Deployment Options

### Option 1: Netlify (Recommended - Free)

1. **Sign up at** [netlify.com](https://netlify.com)

2. **Deploy via Git:**
   ```bash
   # Initialize git repo
   git init
   git add .
   git commit -m "Initial commit"
   
   # Push to GitHub/GitLab
   git remote add origin <your-repo-url>
   git push -u origin main
   ```

3. **Connect to Netlify:**
   - Go to Netlify Dashboard
   - Click "Add new site" → "Import from Git"
   - Select your repository
   - Deploy!

4. **Custom Domain:**
   - In Netlify dashboard: Domain Settings → Add custom domain
   - Enter `www.netserve.in`
   - Update DNS records at your domain registrar

### Option 2: Vercel (Free)

1. **Install Vercel CLI:**
   ```bash
   npm install -g vercel
   ```

2. **Deploy:**
   ```bash
   vercel
   ```

3. **Add custom domain in Vercel dashboard**

### Option 3: Your Own Hosting

1. **Upload files via FTP/SFTP** to your hosting server

2. **Configure domain:**
   - Point `www.netserve.in` to your server IP
   - Upload files to `public_html` or `www` directory

3. **Enable HTTPS** (most hosts provide free Let's Encrypt)

### Option 4: GitHub Pages (Free)

1. **Create GitHub repository**

2. **Push code:**
   ```bash
   git init
   git add .
   git commit -m "Initial commit"
   git branch -M main
   git remote add origin <your-repo-url>
   git push -u origin main
   ```

3. **Enable GitHub Pages:**
   - Go to repo Settings → Pages
   - Source: Deploy from branch → main → / (root)
   - Save

4. **Add custom domain** in Pages settings

## 🔧 Form Backend Setup

The contact form needs a backend to actually send emails. Options:

### Option A: Formspree (Easiest)

1. Sign up at [formspree.io](https://formspree.io)
2. Create a new form
3. Replace the form action in `index.html`:
   ```html
   <form action="https://formspree.io/f/your-form-id" method="POST">
   ```

### Option B: Netlify Forms

If hosting on Netlify, just add `netlify` attribute:
```html
<form name="contact" netlify>
```

### Option C: Your Own Backend

Create an API endpoint and update the JavaScript form handler.

## 📊 Features Included

✅ Fully responsive design (mobile, tablet, desktop)
✅ Modern gradient design
✅ Smooth scroll navigation
✅ Animated statistics counter
✅ Portfolio filter system
✅ Contact form with validation
✅ Social media links
✅ SEO optimized
✅ Fast loading
✅ Cross-browser compatible

## 🛠️ Tech Stack

- **HTML5** - Semantic markup
- **CSS3** - Custom styles with CSS variables
- **JavaScript** - Vanilla JS (no frameworks)
- **Font Awesome** - Icons
- **Google Fonts** - Inter font family

## 📝 To-Do / Future Enhancements

- [ ] Add real portfolio images
- [ ] Integrate analytics (Google Analytics / Plausible)
- [ ] Add blog section
- [ ] Add testimonials section
- [ ] Create admin panel for easy updates
- [ ] Add dark mode toggle
- [ ] Implement service worker for PWA
- [ ] Add multi-language support

## 🎯 SEO Tips

1. **Update meta tags** in `<head>`:
   ```html
   <meta name="description" content="Your unique description">
   <meta name="keywords" content="your, keywords, here">
   ```

2. **Add Open Graph tags** for social sharing:
   ```html
   <meta property="og:title" content="NetServe">
   <meta property="og:description" content="Your description">
   <meta property="og:image" content="URL to image">
   ```

3. **Create sitemap.xml** and submit to Google Search Console

4. **Add robots.txt** for crawl control

## 📞 Support

For questions or customization help, contact:
- Email: hello@netserve.in
- Website: www.netserve.in

---

**Built with ❤️ by NetVision**
