# Push to GitHub Repository Script
# Repository: https://github.com/weacttogetherngo/we_act_together.git

Write-Host "========================================" -ForegroundColor Cyan
Write-Host "Push to GitHub - We Act Together" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""

# Check if Git is installed
Write-Host "Checking Git installation..." -ForegroundColor Yellow
try {
    $gitVersion = git --version 2>&1
    Write-Host "✓ Git is installed: $gitVersion" -ForegroundColor Green
} catch {
    Write-Host "✗ Git is not installed!" -ForegroundColor Red
    Write-Host ""
    Write-Host "Please install Git first:" -ForegroundColor Yellow
    Write-Host "1. Go to: https://git-scm.com/download/win" -ForegroundColor White
    Write-Host "2. Download and install Git" -ForegroundColor White
    Write-Host "3. Close and reopen PowerShell" -ForegroundColor White
    Write-Host "4. Run this script again" -ForegroundColor White
    Write-Host ""
    Write-Host "Press any key to open the download page..."
    $null = $Host.UI.RawUI.ReadKey("NoEcho,IncludeKeyDown")
    Start-Process "https://git-scm.com/download/win"
    exit 1
}

Write-Host ""

# Check if already a git repository
if (Test-Path .git) {
    Write-Host "Git repository already initialized." -ForegroundColor Yellow
    $gitStatus = git status --short 2>&1
    if ($gitStatus) {
        Write-Host "You have uncommitted changes." -ForegroundColor Yellow
    }
} else {
    Write-Host "Initializing Git repository..." -ForegroundColor Yellow
    git init
    if ($LASTEXITCODE -eq 0) {
        Write-Host "✓ Git repository initialized" -ForegroundColor Green
    } else {
        Write-Host "✗ Failed to initialize Git repository" -ForegroundColor Red
        exit 1
    }
}

Write-Host ""

# Check if remote already exists
$remoteExists = git remote get-url origin 2>&1
if ($LASTEXITCODE -eq 0) {
    Write-Host "Remote 'origin' already exists: $remoteExists" -ForegroundColor Yellow
    $update = Read-Host "Update to new repository URL? (y/n)"
    if ($update -eq "y") {
        git remote set-url origin https://github.com/weacttogetherngo/we_act_together.git
        Write-Host "✓ Remote URL updated" -ForegroundColor Green
    }
} else {
    Write-Host "Adding remote repository..." -ForegroundColor Yellow
    git remote add origin https://github.com/weacttogetherngo/we_act_together.git
    if ($LASTEXITCODE -eq 0) {
        Write-Host "✓ Remote repository added" -ForegroundColor Green
    } else {
        Write-Host "✗ Failed to add remote repository" -ForegroundColor Red
        exit 1
    }
}

Write-Host ""

# Add all files
Write-Host "Adding files to Git..." -ForegroundColor Yellow
git add .
if ($LASTEXITCODE -eq 0) {
    Write-Host "✓ Files added" -ForegroundColor Green
} else {
    Write-Host "✗ Failed to add files" -ForegroundColor Red
    exit 1
}

Write-Host ""

# Check if there are changes to commit
$status = git status --porcelain
if (-not $status) {
    Write-Host "No changes to commit." -ForegroundColor Yellow
    $hasCommits = git log --oneline -1 2>&1
    if ($LASTEXITCODE -eq 0) {
        Write-Host "Repository already has commits." -ForegroundColor Yellow
    }
} else {
    # Create commit
    Write-Host "Creating commit..." -ForegroundColor Yellow
    git commit -m "Initial commit: We Act Together NGO website"
    if ($LASTEXITCODE -eq 0) {
        Write-Host "✓ Commit created" -ForegroundColor Green
    } else {
        Write-Host "✗ Failed to create commit" -ForegroundColor Red
        exit 1
    }
}

Write-Host ""

# Rename branch to main
Write-Host "Setting branch to 'main'..." -ForegroundColor Yellow
git branch -M main 2>&1 | Out-Null
Write-Host "✓ Branch set to 'main'" -ForegroundColor Green

Write-Host ""
Write-Host "========================================" -ForegroundColor Cyan
Write-Host "Ready to Push!" -ForegroundColor Green
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""
Write-Host "Next step: Push to GitHub" -ForegroundColor Yellow
Write-Host ""
Write-Host "You'll be prompted for:" -ForegroundColor Yellow
Write-Host "  Username: weacttogetherngo" -ForegroundColor White
Write-Host "  Password: Use a Personal Access Token" -ForegroundColor White
Write-Host ""
Write-Host "Create token at: https://github.com/settings/tokens" -ForegroundColor Cyan
Write-Host "  - Select 'repo' scope" -ForegroundColor White
Write-Host ""
$push = Read-Host "Push to GitHub now? (y/n)"

if ($push -eq "y") {
    Write-Host ""
    Write-Host "Pushing to GitHub..." -ForegroundColor Yellow
    Write-Host "(You'll be prompted for credentials)" -ForegroundColor Yellow
    Write-Host ""
    git push -u origin main
    
    if ($LASTEXITCODE -eq 0) {
        Write-Host ""
        Write-Host "========================================" -ForegroundColor Green
        Write-Host "✓ Successfully pushed to GitHub!" -ForegroundColor Green
        Write-Host "========================================" -ForegroundColor Green
        Write-Host ""
        Write-Host "View your repository:" -ForegroundColor Cyan
        Write-Host "https://github.com/weacttogetherngo/we_act_together" -ForegroundColor White
        Write-Host ""
        Write-Host "Next: Deploy your website!" -ForegroundColor Yellow
        Write-Host "  - Netlify: https://app.netlify.com" -ForegroundColor White
        Write-Host "  - Vercel: https://vercel.com" -ForegroundColor White
    } else {
        Write-Host ""
        Write-Host "✗ Push failed. Common issues:" -ForegroundColor Red
        Write-Host "  - Authentication failed: Use Personal Access Token" -ForegroundColor Yellow
        Write-Host "  - Repository not found: Check repository URL" -ForegroundColor Yellow
        Write-Host "  - Network issues: Check internet connection" -ForegroundColor Yellow
    }
} else {
    Write-Host ""
    Write-Host "To push manually, run:" -ForegroundColor Yellow
    Write-Host "  git push -u origin main" -ForegroundColor Cyan
}

Write-Host ""

