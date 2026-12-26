@echo off
cd /d "%~dp0"
if not exist "target\release\NeutronShell.exe" (
  echo Run 1-BUILD-AND-TRY first.
  pause
  exit /b 1
)
echo This replaces the Windows taskbar, Start, Alt+Tab and Win+V while it runs.
echo To undo it: right-click the bar and choose Quit, or run RESTORE-TASKBAR.
pause
"target\release\NeutronShell.exe" --install
