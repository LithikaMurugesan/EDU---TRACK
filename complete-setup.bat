@echo off
echo ========================================
echo    EDU-TRACK COMPLETE SETUP
echo ========================================
echo.

cd student-success-hub-main\server

echo [1/6] Installing server dependencies...
call npm install
if errorlevel 1 (
    echo ERROR: Failed to install server dependencies
    pause
    exit /b 1
)

echo.
echo [2/6] Setting up database...
call npx prisma generate
call npx prisma db push --force-reset
if errorlevel 1 (
    echo ERROR: Database setup failed
    pause
    exit /b 1
)

echo.
echo [3/6] Creating Super Admin...
call npx tsx prisma/production-seed.ts
if errorlevel 1 (
    echo ERROR: Failed to create Super Admin
    pause
    exit /b 1
)

echo.
echo [4/6] Starting server...
start "EDU-TRACK Server" cmd /k "npm run dev"

timeout /t 5 > nul

cd ..\client

echo.
echo [5/6] Installing client dependencies...
call npm install
if errorlevel 1 (
    echo ERROR: Failed to install client dependencies
    pause
    exit /b 1
)

echo.
echo [6/6] Starting client...
start "EDU-TRACK Client" cmd /k "npm run dev"

echo.
echo ========================================
echo    SETUP COMPLETE!
echo ========================================
echo.
echo LOGIN CREDENTIALS:
echo Email: superadmin@edutrack.system
echo Password: SuperAdmin@2024!
echo.
echo Server: http://localhost:5000
echo Client: http://localhost:8080
echo.
echo The application will open in your browser shortly.
echo.
pause