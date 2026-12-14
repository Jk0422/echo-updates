@echo off
title Echo 1.4.10 installer
cd /d "%~dp0"
echo Putting the Echo 1.4.10 installer back together...
copy /b Echo-Setup-1.4.10.part0+Echo-Setup-1.4.10.part1+Echo-Setup-1.4.10.part2+Echo-Setup-1.4.10.part3+Echo-Setup-1.4.10.part4+Echo-Setup-1.4.10.part5 Echo-Setup-1.4.10.exe >nul
for %%A in (Echo-Setup-1.4.10.exe) do if not "%%~zA"=="126054997" (echo Something went wrong: the file size is wrong. Tell Claude. & pause & exit /b)
del Echo-Setup-1.4.10.part0 Echo-Setup-1.4.10.part1 Echo-Setup-1.4.10.part2 Echo-Setup-1.4.10.part3 Echo-Setup-1.4.10.part4 Echo-Setup-1.4.10.part5
echo Closing Echo if it is open, so it can be updated...
taskkill /im Echo.exe /f >nul 2>&1
timeout /t 2 /nobreak >nul
echo Done! Starting the Echo installer...
start "" "Echo-Setup-1.4.10.exe"
