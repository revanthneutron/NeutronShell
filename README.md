# Neutron Shell

A dark, animated replacement for the Windows 11 taskbar and Start menu, with a cyan Neutron look.

It is a personal version of [Smooth](https://github.com/fursonek/smooth) 0.5.0 (commit 54532c4) by fursonek and contributors.
Most of the work is theirs. Modified by Revanth on 2026-12-26; see "Changed from Smooth" below.

## Install

You need **Windows 11, 64-bit**. You do not need Rust or any developer tools.

1. Open **Releases** on the right side of this page and download `NeutronShell-Setup.exe`.
2. Run it and choose **Yes**. It installs for your user only.
3. Windows may show "Windows protected your PC", because the program is not code-signed. If you downloaded it from this page
   and want to go on, choose **More info**, then **Run anyway**. All the source code is here if you want to check it or build it yourself.

While it runs, it takes the place of the Windows taskbar, Start and Alt+Tab.

## Go back to the normal taskbar

- **For now:** right-click the bar and choose **Quit**. The Windows taskbar comes back.
- **For good:** Windows Settings > Apps > Installed apps > Neutron Shell > Uninstall.
- **If the taskbar is still missing:** press Win+R, paste this and press Enter:
  `"%LOCALAPPDATA%\Programs\NeutronShell\NeutronShell.exe" --restore`

## Changed from Smooth

- Own name, program file, install folder and data folder
- Self-update removed from use, so Smooth releases cannot replace this build. For a new version, download it here again
- Defaults: dark, cyan accent, fast animations, English
- Neutron logo (core and three quarks) as program icon, Start button and pill; the quarks orbit when Start opens
- Disk, network and AI rings on the bar
- Quick settings: Airplane mode, Live captions, Hotspot and Project tiles
- Start search: `claude ...`, `cl ...` and `gpt ...` open that chat with your question; `.in` addresses open directly

Your settings: `%LOCALAPPDATA%\Neutron Shell\config.toml`

## Build it yourself

Needs Windows 11 x64, Rust 1.90+ and the Visual Studio C++ build tools.

1. `1-BUILD-AND-TRY.bat` builds it and starts it beside your normal taskbar.
2. `2-INSTALL.bat` installs that build.
3. `3-MAKE-INSTALLER.bat` makes `dist\NeutronShell-Setup.exe` for other PCs.
4. `RESTORE-TASKBAR.bat` brings the Windows taskbar back if anything goes wrong.

Defaults in code: `crates/core/src/config.rs`

## License

GPL-3.0, see [LICENSE](LICENSE). The `motion`, `shapes` and `compose` crates are MIT or Apache-2.0.
There is no warranty.
