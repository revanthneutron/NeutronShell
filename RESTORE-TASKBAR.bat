@echo off
cd /d "%~dp0"
"target\release\NeutronShell.exe" --quit
"target\release\NeutronShell.exe" --restore
echo The Windows taskbar should be back.
pause
