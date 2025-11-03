#!/bin/bash

# Deployment Helper Script for Research Website
# This script helps prepare your website for GitHub Pages deployment

echo "Research Website Deployment Helper"
echo "=================================="
echo ""

# Check if git is installed
if ! command -v git &> /dev/null; then
    echo "Git is not installed. Please install git first."
    exit 1
fi

# Initialize git repository if not already done
if [ ! -d .git ]; then
    echo "Initializing git repository..."
    git init
    echo "Git repository initialized."
else
    echo "Git repository already exists."
fi

# Create .gitignore if it doesn't exist
if [ ! -f .gitignore ]; then
    echo "Creating .gitignore..."
    cat > .gitignore << EOL
# OS Files
.DS_Store
Thumbs.db

# Editor files
*.swp
*~
.vscode/
.idea/

# Temporary files
*.tmp
*.bak
EOL
    echo ".gitignore created."
fi

# Check for required files
echo ""
echo "Checking for required files..."
required_files=("index.html" "_config.yml" "README.md")
missing_files=()

for file in "${required_files[@]}"; do
    if [ -f "$file" ]; then
        echo "✓ $file found"
    else
        echo "✗ $file missing"
        missing_files+=("$file")
    fi
done

echo ""
echo "Checking for image files..."
image_files=("profile_new.png" "research_pic1.png" "research_pic2.png" "research_pic3.png" "research_transition.png" "hypersonic_transitional_wakes.png" "NASA_roughness_computations.png" "purdue_collaboration.png")
missing_images=()

for img in "${image_files[@]}"; do
    if [ -f "$img" ]; then
        echo "✓ $img found"
    else
        echo "✗ $img missing - Please add this image file"
        missing_images+=("$img")
    fi
done

echo ""
echo "Checking for CV..."
if [ -f "CV_AD_Austin.pdf" ]; then
    echo "✓ CV_AD_Austin.pdf found"
else
    echo "✗ CV_AD_Austin.pdf missing - Please add your CV file"
fi

# Summary
echo ""
echo "=================================="
echo "Deployment Summary"
echo "=================================="

if [ ${#missing_files[@]} -eq 0 ] && [ ${#missing_images[@]} -eq 0 ]; then
    echo "✓ All required files are present!"
    echo ""
    echo "Next steps:"
    echo "1. Add and commit your files:"
    echo "   git add ."
    echo "   git commit -m 'Initial website commit'"
    echo ""
    echo "2. Create a GitHub repository named:"
    echo "   - [your-username].github.io (for user site)"
    echo "   - OR any name (for project site)"
    echo ""
    echo "3. Add the remote and push:"
    echo "   git remote add origin https://github.com/[your-username]/[repo-name].git"
    echo "   git push -u origin main"
    echo ""
    echo "4. Enable GitHub Pages in repository settings"
    echo ""
    echo "Your site will be available at:"
    echo "   https://[your-username].github.io (for user site)"
    echo "   https://[your-username].github.io/[repo-name] (for project site)"
else
    echo "⚠ Some files are missing. Please add them before deploying."
    if [ ${#missing_images[@]} -gt 0 ]; then
        echo ""
        echo "Missing images:"
        for img in "${missing_images[@]}"; do
            echo "  - $img"
        done
    fi
fi

echo ""
echo "For local testing, run:"
echo "   python3 -m http.server 8000"
echo "Then visit http://localhost:8000"