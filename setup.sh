#!/bin/bash

# Student Performance API - Quick Start Script

echo "======================================"
echo "Student Performance API - Setup"
echo "======================================"
echo ""

# Check if git is initialized
if [ ! -d ".git" ]; then
    echo "1. Initializing Git repository..."
    git init
    git add .
    git commit -m "Initial commit - Student Performance API"
    echo "✓ Git repository initialized"
else
    echo "✓ Git repository already exists"
fi

echo ""
echo "======================================"
echo "DEPLOYMENT OPTIONS"
echo "======================================"
echo ""
echo "Option 1: Railway.app (Recommended)"
echo "  - Free tier with generous limits"
echo "  - Free MySQL database included"
echo "  - Automatic deployment from GitHub"
echo "  Steps:"
echo "    1. Push code to GitHub"
echo "    2. Visit https://railway.app"
echo "    3. Connect GitHub account"
echo "    4. Select this repository"
echo "    5. Click Deploy"
echo ""
echo "Option 2: Render.com"
echo "  - Free tier available"
echo "  - Automatic deployment from GitHub"
echo "  Steps:"
echo "    1. Push code to GitHub"
echo "    2. Visit https://render.com"
echo "    3. Create new Web Service"
echo "    4. Connect GitHub"
echo "    5. Configure and deploy"
echo ""
echo "Option 3: Local Docker Development"
echo "  - Test locally before deployment"
echo "  - Requires Docker and Docker Compose"
echo "  Command: docker-compose up -d"
echo ""

# Check if Maven is available
if ! command -v mvn &> /dev/null; then
    echo ""
    echo "======================================"
    echo "Note: Maven not found"
    echo "======================================"
    echo "Maven is not installed on this system."
    echo "This is OK! Cloud platforms (Railway, Render)"
    echo "will automatically build your project."
    echo ""
    echo "For local building, install Maven:"
    echo "  Windows: https://maven.apache.org/download.cgi"
    echo "  macOS: brew install maven"
    echo "  Linux: apt-get install maven"
else
    echo ""
    echo "======================================"
    echo "Maven Build Available"
    echo "======================================"
    echo "Maven is installed. You can build locally:"
    echo "  mvn clean package -DskipTests"
    echo ""
fi

# Check if Docker is available
if ! command -v docker &> /dev/null; then
    echo "Note: Docker not found (optional for local testing)"
else
    echo "✓ Docker available for local testing"
    echo ""
fi

echo ""
echo "======================================"
echo "NEXT STEPS"
echo "======================================"
echo ""
echo "1. Update GitHub repository details (if needed)"
echo "2. Push code to GitHub:"
echo "   git remote add origin [YOUR_GITHUB_URL]"
echo "   git push -u origin main"
echo ""
echo "3. Choose deployment platform and follow steps above"
echo ""
echo "4. For detailed instructions, see DEPLOYMENT.md"
echo ""
echo "======================================"
echo ""
