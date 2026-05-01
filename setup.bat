@echo off
REM Student Performance API - Quick Start Script for Windows

echo ======================================
echo Student Performance API - Setup
echo ======================================
echo.

REM Check if git is initialized
if not exist ".git" (
    echo 1. Initializing Git repository...
    git init
    git add .
    git commit -m "Initial commit - Student Performance API"
    echo / Git repository initialized
) else (
    echo / Git repository already exists
)

echo.
echo ======================================
echo DEPLOYMENT OPTIONS
echo ======================================
echo.
echo Option 1: Railway.app (Recommended)
echo   - Free tier with generous limits
echo   - Free MySQL database included
echo   - Automatic deployment from GitHub
echo   Steps:
echo     1. Push code to GitHub
echo     2. Visit https://railway.app
echo     3. Connect GitHub account
echo     4. Select this repository
echo     5. Click Deploy
echo.
echo Option 2: Render.com
echo   - Free tier available
echo   - Automatic deployment from GitHub
echo   Steps:
echo     1. Push code to GitHub
echo     2. Visit https://render.com
echo     3. Create new Web Service
echo     4. Connect GitHub
echo     5. Configure and deploy
echo.
echo Option 3: Local Docker Development
echo   - Test locally before deployment
echo   - Requires Docker Desktop
echo   Command: docker-compose up -d
echo.

REM Check if Maven is available
where mvn >nul 2>nul
if %ERRORLEVEL% NEQ 0 (
    echo.
    echo ======================================
    echo Note: Maven not found
    echo ======================================
    echo Maven is not installed on this system.
    echo This is OK! Cloud platforms (Railway, Render)
    echo will automatically build your project.
    echo.
    echo For local building, install Maven:
    echo   Download: https://maven.apache.org/download.cgi
    echo   Or use: choco install maven
) else (
    echo.
    echo ======================================
    echo Maven Build Available
    echo ======================================
    echo Maven is installed. You can build locally:
    echo   mvn clean package -DskipTests
    echo.
)

REM Check if Docker is available
where docker >nul 2>nul
if %ERRORLEVEL% EQU 0 (
    echo / Docker available for local testing
    echo.
)

echo.
echo ======================================
echo NEXT STEPS
echo ======================================
echo.
echo 1. Update GitHub repository details (if needed)
echo 2. Push code to GitHub:
echo    git remote add origin [YOUR_GITHUB_URL]
echo    git push -u origin main
echo.
echo 3. Choose deployment platform and follow steps above
echo.
echo 4. For detailed instructions, see DEPLOYMENT.md
echo.
echo ======================================
echo.

pause
