# Git Setup Script for We Act Together
# Run this script after installing Git and creating a GitHub repository

Write-Host "========================================" -ForegroundColor Cyan
Write-Host "We Act Together - Git Setup" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""

# Check if Git is installed
Write-Host "Checking Git installation..." -ForegroundColor Yellow
try {
    $gitVersion = git --version
    Write-Host "✓ Git is installed: $gitVersion" -ForegroundColor Green
} catch {
    Write-Host "✗ Git is not installed!" -ForegroundColor Red
    Write-Host "Please install Git from: https://git-scm.com/download/win" -ForegroundColor Yellow
    Write-Host "Then run this script again." -ForegroundColor Yellow
    exit 1
}

Write-Host ""

# Check if already a git repository
if (Test-Path .git) {
    Write-Host "Git repository already initialized." -ForegroundColor Yellow
    $continue = Read-Host "Continue anyway? (y/n)"
    if ($continue -ne "y") {
        exit 0
    }
} else {
    Write-Host "Initializing Git repository..." -ForegroundColor Yellow
    git init
    Write-Host "✓ Git repository initialized" -ForegroundColor Green
}

Write-Host ""

# Add all files
Write-Host "Adding files to Git..." -ForegroundColor Yellow
git add .
Write-Host "✓ Files added" -ForegroundColor Green

Write-Host ""

# Create initial commit
Write-Host "Creating initial commit..." -ForegroundColor Yellow
git commit -m "Initial commit: We Act Together NGO website"
Write-Host "✓ Initial commit created" -ForegroundColor Green

Write-Host ""

# Get repository URL
Write-Host "========================================" -ForegroundColor Cyan
Write-Host "Next Steps:" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""
Write-Host "1. Create a repository on GitHub:" -ForegroundColor Yellow
Write-Host "   - Go to: https://github.com/new" -ForegroundColor White
Write-Host "   - Name it: weacttogether (or your preferred name)" -ForegroundColor White
Write-Host "   - Make it PUBLIC (required for free GitHub Pages)" -ForegroundColor White
Write-Host "   - DO NOT initialize with README" -ForegroundColor White
Write-Host ""
Write-Host "2. Copy your repository URL (looks like:)" -ForegroundColor Yellow
Write-Host "   https://github.com/yourusername/weacttogether.git" -ForegroundColor White
Write-Host ""
Write-Host "3. Run these commands (replace URL with yours):" -ForegroundColor Yellow
Write-Host ""
Write-Host "   git remote add origin https://github.com/yourusername/weacttogether.git" -ForegroundColor Cyan
Write-Host "   git branch -M main" -ForegroundColor Cyan
Write-Host "   git push -u origin main" -ForegroundColor Cyan
Write-Host ""
Write-Host "4. When prompted for password, use a Personal Access Token:" -ForegroundColor Yellow
Write-Host "   - Create one at: https://github.com/settings/tokens" -ForegroundColor White
Write-Host "   - Select 'repo' scope" -ForegroundColor White
Write-Host ""
Write-Host "========================================" -ForegroundColor Cyan
Write-Host "Setup complete! Follow the steps above." -ForegroundColor Green
Write-Host "========================================" -ForegroundColor Cyan

