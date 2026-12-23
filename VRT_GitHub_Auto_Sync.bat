@echo off
setlocal
cd /d "%~dp0"

echo ==========================================
echo        VRT - GitHub Auto Sync
echo ==========================================
echo.

git add .
if errorlevel 1 (
    echo [ERROR] Could not stage changes.
    pause
    exit /b 1
)

git diff --cached --quiet
if %errorlevel%==0 (
    echo No new changes to upload.
    echo.
    pause
    exit /b 0
)

git commit -m "Auto sync update"
if errorlevel 1 (
    echo [ERROR] Commit failed.
    pause
    exit /b 1
)

git push origin main
if errorlevel 1 (
    echo [ERROR] Push failed. Check your internet connection or GitHub authentication.
    pause
    exit /b 1
)

echo.
echo ==========================================
echo        GitHub updated successfully!
echo ==========================================
echo.
pause
