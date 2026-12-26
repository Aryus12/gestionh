@echo off
echo === Test Build Local ===
echo.
echo 1. Verification TypeScript...
call npm run typecheck
if %errorlevel% neq 0 (
    echo Erreur TypeScript
    pause
    exit /b 1
)
echo.
echo 2. Build...
call npm run build
if %errorlevel% neq 0 (
    echo Erreur Build
    pause
    exit /b 1
)
echo.
echo Succes !
pause
