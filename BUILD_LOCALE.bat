@echo off
echo === Build Local H & H Gestion ===
echo.
echo 1. Nettoyage...
if exist .next rmdir /s /q .next
if exist node_modules (
    echo Installation des dependances...
    call npm install
)
echo.
echo 2. Build...
call npm run build
if %errorlevel% neq 0 (
    echo Erreur de build
    pause
    exit /b 1
)
echo.
echo Succes ! Le dossier .next a ete cree.
pause
