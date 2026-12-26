@echo off
cd /d "%~dp0"
set "PAGINA=%~dp0docs\index.html"
if not exist "%PAGINA%" (
  echo No encuentro la carpeta "docs". Descomprimi el ZIP completo y proba de nuevo.
  pause
  exit /b 1
)
set "URL=file:///%PAGINA:\=/%"
set "NAV="
for %%N in (
  "%ProgramFiles%\Google\Chrome\Application\chrome.exe"
  "%ProgramFiles(x86)%\Google\Chrome\Application\chrome.exe"
  "%LocalAppData%\Google\Chrome\Application\chrome.exe"
  "%ProgramFiles(x86)%\Microsoft\Edge\Application\msedge.exe"
  "%ProgramFiles%\Microsoft\Edge\Application\msedge.exe"
) do if not defined NAV if exist %%N set "NAV=%%~N"
if defined NAV (
  start "" "%NAV%" --app="%URL%"
) else (
  start "" "%PAGINA%"
)
