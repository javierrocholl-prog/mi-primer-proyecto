@echo off
chcp 65001 >nul
cd /d "%~dp0"
echo Publicando la app en Firebase Hosting...
echo.
call firebase deploy --only hosting
echo.
if errorlevel 1 (
  echo *** Hubo un error. Revisa el mensaje de arriba. ***
  echo Si es la primera vez, ejecuta antes: firebase login  y  firebase use --add
) else (
  echo Listo. La app quedo publicada.
)
echo.
pause
