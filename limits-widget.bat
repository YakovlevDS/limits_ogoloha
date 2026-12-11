@echo off
rem ============================================================
rem  OLX Limits - desktop widget for Windows
rem  Opens the dashboard in a small app window (no tabs, no address bar).
rem  1) Set URL below to the address where you host the app.
rem  2) Double-click this file, or put a shortcut to it on the Desktop.
rem  Tip: press Win+Ctrl+T (PowerToys "Always On Top") to keep the window above others.
rem ============================================================

set "URL=https://yakovlevds.github.io/limits_ogoloha/index.html?widget=1"
set "SIZE=--window-size=400,660 --window-position=40,40"

rem Microsoft Edge is preinstalled on Windows 10/11
start "" msedge --app="%URL%" %SIZE% 2>nul && exit /b 0

rem Fallback: Google Chrome
start "" chrome --app="%URL%" %SIZE% 2>nul && exit /b 0

echo Edge or Chrome was not found. Open this address in a browser:
echo %URL%
pause
