@echo off
echo Starting SkillMatch AI...

:: Start Backend in a new window
echo Starting Backend...
start cmd /k "cd backend && npm run dev"

:: Start Frontend in a new window (it will automatically open Chrome)
echo Starting Frontend...
start cmd /k "cd frontend && npm run dev"

echo.
echo Both servers are starting. Chrome should open automatically in a few seconds.
echo Keep the new terminal windows open while using the app.
pause
