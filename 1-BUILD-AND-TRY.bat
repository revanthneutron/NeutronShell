@echo off
cd /d "%~dp0"
where cargo >nul 2>nul
if errorlevel 1 (
  echo Rust is not installed. Get it from https://rustup.rs and run this again.
  pause
  exit /b 1
)
echo Building Neutron Shell. The first build takes a few minutes...
cargo build --release --locked -p smooth-shell
if errorlevel 1 (
  echo.
  echo BUILD FAILED. Copy the red error text and send it to Claude.
  echo If it says your Rust is too old, run: rustup update stable
  pause
  exit /b 1
)
echo.
echo Done. Starting in TRY mode: your normal taskbar stays and no keys are taken.
start "" "target\release\NeutronShell.exe" --try
pause
