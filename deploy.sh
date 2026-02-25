#!/bin/bash

# NetVision Website - GitHub Deploy Script
# Run this after creating the GitHub repository

echo "🦞 NetVision - GitHub Deploy"
echo "===================================="
echo ""

# Configuration
GITHUB_USERNAME="netvision"  # Your GitHub username
REPO_NAME="netvision"

# Navigate to website directory
cd "$(dirname "$0")"

echo "📁 Current directory: $(pwd)"
echo "👤 GitHub Username: ${GITHUB_USERNAME}"
echo "📧 Email: rakesh@jangid.co.in"
echo ""

# Configure git user
git config --global user.name "Rakesh"
git config --global user.email "rakesh@jangid.co.in"

echo "✅ Git user configured"
echo ""

# Check if git is initialized
if [ ! -d ".git" ]; then
    echo "📦 Initializing Git repository..."
    git init
    git add .
    git commit -m "Initial commit - NetVision portfolio website"
else
    echo "📦 Git repository already initialized"
    git add .
    git commit -m "Update NetVision website"
fi

# Rename branch to main
git branch -M main

# Add remote (remove if exists)
git remote remove origin 2>/dev/null
git remote add origin https://github.com/${GITHUB_USERNAME}/${REPO_NAME}.git

echo "🔗 Remote added: https://github.com/${GITHUB_USERNAME}/${REPO_NAME}.git"
echo ""

# Push to GitHub
echo "🚀 Pushing to GitHub..."
git push -u origin main

if [ $? -eq 0 ]; then
    echo ""
    echo "✅ Success! Website pushed to GitHub"
    echo ""
    echo "📍 Next steps:"
    echo "   1. Go to: https://github.com/${GITHUB_USERNAME}/${REPO_NAME}/settings/pages"
    echo "   2. Enable GitHub Pages (Branch: main, Folder: /root)"
    echo "   3. Your site will be live at: https://${GITHUB_USERNAME}.github.io/${REPO_NAME}/"
    echo ""
    echo "🌐 For custom domain (www.netserve.in):"
    echo "   - Add in Pages settings"
    echo "   - Update DNS records at your domain registrar"
    echo ""
    echo "🎉 Your portfolio is almost live!"
else
    echo ""
    echo "❌ Push failed. Check:"
    echo "   - GitHub username is correct"
    echo "   - Repository exists on GitHub"
    echo "   - You're authenticated (use token or SSH)"
    echo ""
    echo "💡 If asked for password, use a Personal Access Token:"
    echo "   https://github.com/settings/tokens"
fi
