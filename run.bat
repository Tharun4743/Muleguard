@echo off
cd /d "%~dp0"
if not exist "node_modules" (
  echo Installing root dependencies...
  call npm install
)
if not exist "client\node_modules" (
  echo Installing client dependencies...
  call npm install --prefix client
)
echo Starting MuleGuard backend and frontend...
call npm start
pause