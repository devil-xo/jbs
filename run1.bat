@echo off
SETLOCAL

:: Go to the folder where this .bat file is located
cd /d "%~dp0"

:: Check if node_modules folder exists
IF NOT EXIST "node_modules" (
    echo Installing dependencies...
    call npm install
)

:: Build and run the project
echo Building and starting the project...
call npm run build:run

ENDLOCAL
pause