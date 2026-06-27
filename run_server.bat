@echo off
setlocal enabledelayedexpansion

echo ==================================================
echo         FOODIEGO ULTRA-AUTO SERVER RUNNER
echo ==================================================
echo.

set "PROJECT_ROOT=%~dp0"
cd /d "%PROJECT_ROOT%"

:: 1. Node.js Check
echo [1/7] Checking Environment...
node -v >nul 2>&1
if %errorlevel% neq 0 (
    echo [ERROR] Node.js is not installed!
    echo Please install Node.js from https://nodejs.org/
    pause
    exit /b
)
echo [OK] Node.js is ready.

:: 1b. Environment Config Check
if not exist "server\.env" (
    echo.
    echo ============================================
    echo ERROR: server\.env file not found!
    echo ============================================
    echo.
    echo Please create server\.env and add:
    echo.
    echo NODE_ENV=development
    echo PORT=5001
    echo MONGO_URI=mongodb://localhost:27017/foodiego
    echo JWT_SECRET=secret123
    echo JWT_EXPIRE=30d
    echo GEMINI_API_KEY=YOUR_GEMINI_API_KEY
    echo.
    pause
    exit /b
)

:: 2. Root Dependency Check
echo [2/7] Checking Root Dependencies...
if not exist "node_modules\" (
    if exist "package.json" (
        echo [INFO] Installing root dependencies...
        call npm install
    )
)
echo [OK] Root environment verified.

:: 3. Server Dependency Check
echo [3/7] Checking Server Dependencies...
if not exist "server\node_modules\" (
    echo [INFO] Installing server dependencies... This may take a minute...
    cd server
    call npm install
    cd ..
)
echo [OK] Server dependencies are ready.

:: 4. Data Seeding (For New Devices)
echo [4/7] Checking Initial Data...
set "DATA_EXISTS=0"
if exist "server\database\products\" (
    for /f %%i in ('dir /b "server\database\products\*.json" 2^>nul') do set "DATA_EXISTS=1"
)

if "!DATA_EXISTS!"=="0" (
    echo [INFO] No data found. Seeding initial restaurant and products...
    node server/create_sample_restaurant.js
    echo [INFO] Updating product images with high-quality versions...
    node update_images_v2.js
    echo [OK] Data seeded successfully.
) else (
    echo [OK] Existing data found.
)

:: 5. MongoDB Intelligence
echo [5/7] Checking Database Service...
sc query MongoDB >nul 2>&1
if %errorlevel% equ 0 (
    echo [INFO] MongoDB Service detected.
    for /f "tokens=4" %%a in ('sc query MongoDB ^| findstr STATE') do set "MONGO_STATE=%%a"
    if "!MONGO_STATE!"=="RUNNING" (
        echo [OK] MongoDB is running.
    ) else (
        echo [INFO] MongoDB is stopped. Attempting to start...
        net start MongoDB >nul 2>&1
        if !errorlevel! equ 0 (
            echo [OK] MongoDB started successfully.
        ) else (
            echo [WARN] Could not start MongoDB service. 
            echo [INFO] Don't worry, the server will fallback to File-DB automatically.
        )
    )
) else (
    echo [INFO] MongoDB not installed as a service.
    echo [INFO] Server will use built-in File-DB system.
)

:: 6. Port Cleanup
echo [6/7] Cleaning up network ports...
:: Using more specific search to avoid killing wrong processes
for /f "tokens=5" %%a in ('netstat -aon ^| findstr /C:":5000 "') do taskkill /f /pid %%a >nul 2>&1
for /f "tokens=5" %%a in ('netstat -aon ^| findstr /C:":5001 "') do taskkill /f /pid %%a >nul 2>&1
echo [OK] Ports 5000 and 5001 are clear.

:: 7. Directory Check
echo [7/7] Checking File System...
if not exist "uploads" mkdir uploads
if not exist "server\database\activityLogs" mkdir server\database\activityLogs
echo [OK] File system verified.

echo.
echo ==================================================
echo [SUCCESS] Starting FoodieGo Backend...
echo.
echo Customer:  http://localhost:5001/index.html
echo Dashboard: http://localhost:5001/restaurant/dashboard.html
echo Riders:    http://localhost:5001/riders/index.html
echo.
echo [INFO] Local Network Access:
for /f "tokens=2 delims=:" %%a in ('ipconfig ^| findstr "IPv4 Address"') do (
    set "IP=%%a"
    set "IP=!IP:~1!"
    echo http://!IP!:5001/index.html
)
echo ==================================================
echo.

:: Auto-open browser
start http://localhost:5001/index.html

cd server
npm start

pause
