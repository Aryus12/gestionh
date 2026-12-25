@echo off
echo Installation des dependances PWA...
call npm install next-pwa@5.6.0
echo.
echo Installation terminee !
echo.
echo Pour tester la PWA :
echo 1. Lancez : npm run build
echo 2. Lancez : npm start
echo 3. Ouvrez http://localhost:3000 dans Chrome
echo 4. Vous verrez l'icone d'installation dans la barre d'adresse
pause
