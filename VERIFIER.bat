@echo off
echo Verification du projet H & H Gestion...
echo.
echo 1. Verification TypeScript...
call npm run typecheck
if %errorlevel% neq 0 (
    echo Erreur TypeScript detectee
    pause
    exit /b 1
)
echo.
echo 2. Verification ESLint...
call npm run lint
if %errorlevel% neq 0 (
    echo Erreur ESLint detectee
    pause
    exit /b 1
)
echo.
echo 3. Build...
call npm run build
if %errorlevel% neq 0 (
    echo Erreur de build detectee
    pause
    exit /b 1
)
echo.
echo Toutes les verifications ont reussi !
pause
