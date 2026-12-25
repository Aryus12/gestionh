@echo off
echo Creation de l'archive ZIP H-H-GESTION-ADMIN-UNIQUE-FINAL.zip...
cd %~dp0..
powershell -Command "Compress-Archive -Path 'H-H-Gestion-projet-connecte' -DestinationPath 'H-H-GESTION-ADMIN-UNIQUE-FINAL.zip' -Force"
echo Archive creee avec succes !
pause
