@echo off
cd /d "%~dp0"
rem Puts the Visual C++ runtime inside the program, so it runs on PCs without developer tools.
set "RUSTFLAGS=-C target-feature=+crt-static"
echo Building. This takes a few minutes...
cargo build --release --locked -p smooth-shell --target-dir target\installer
if errorlevel 1 (
  echo.
  echo BUILD FAILED. Copy the red error text and send it to Claude.
  pause
  exit /b 1
)
if not exist dist mkdir dist
copy /y "target\installer\release\NeutronShell.exe" "dist\NeutronShell-Setup.exe" >nul
if errorlevel 1 (
  echo Could not write dist\NeutronShell-Setup.exe. Close it if it is open, then try again.
  pause
  exit /b 1
)
copy /y LICENSE "dist\LICENSE.txt" >nul
if exist "dist\NeutronShell-source.zip" del "dist\NeutronShell-source.zip"
tar -a -c -f "dist\NeutronShell-source.zip" crates docs Cargo.toml Cargo.lock rustfmt.toml LICENSE README.md CHANGELOG.md 1-BUILD-AND-TRY.bat 2-INSTALL.bat 3-MAKE-INSTALLER.bat RESTORE-TASKBAR.bat UNINSTALL.bat
if errorlevel 1 echo WARNING: the source zip was not made. Add the source yourself before sharing.
echo.
echo DONE. Your installer is dist\NeutronShell-Setup.exe
start "" explorer "%~dp0dist"
pause
