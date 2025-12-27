@echo off
cd /d "%~dp0"

echo.
echo 🚀 Starting Avvo Scraper...
echo.

REM Check if Python 3 is installed
python --version >nul 2>&1
if errorlevel 1 (
    echo ❌ Error: Python is not installed.
    echo    Please install Python 3 from https://www.python.org/
    echo    Make sure to check "Add Python to PATH" during installation.
    pause
    exit /b 1
)

REM Check if pip is installed
python -m pip --version >nul 2>&1
if errorlevel 1 (
    echo ❌ Error: pip is not installed.
    echo    Please install pip
    pause
    exit /b 1
)

REM Check and install dependencies
echo 📦 Checking dependencies...
python -c "import undetected_chromedriver" >nul 2>&1
if errorlevel 1 (
    echo 📥 Installing required packages (this may take a minute)...
    python -m pip install -q -r requirements.txt
    if errorlevel 1 (
        echo ❌ Error: Failed to install dependencies.
        echo    Try running: python -m pip install -r requirements.txt
        pause
        exit /b 1
    )
    echo ✅ Dependencies installed!
) else (
    echo ✅ All dependencies are installed
)

echo.
echo ▶️  Running scraper...
echo.

REM Run the scraper
python avvo_scraper_direct_to_csv.py

echo.
pause

