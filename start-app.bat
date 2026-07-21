@echo off
echo Starting EDU-TRACK System...
echo.

cd student-success-hub-main\server
echo Starting server on port 5000...
start "EDU-TRACK Server" cmd /k "npm run dev"

timeout /t 3 > nul

cd ..\client
echo Starting client on port 8080...
start "EDU-TRACK Client" cmd /k "npm run dev"

echo.
echo Both services started!
echo Server: http://localhost:5000
echo Client: http://localhost:8080
echo.
pause