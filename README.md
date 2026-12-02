# Copilot Key to VS Code

[![License: MIT](https://img.shields.io/badge/License-MIT-blue.svg)](LICENSE)
[![Platform](https://img.shields.io/badge/platform-Windows%2010%20%7C%2011-lightgrey)](#requirements)

[English](README.md) · [Español](README.es.md) · [Galego](README.gl.md)

Remap the Windows **Copilot key** to open **Visual Studio Code** instead of Microsoft Copilot. One small PowerShell script, one interactive installer — no path editing, no registry changes.

## Features

- The Copilot key launches VS Code; Windows never opens Copilot.
- Interactive installer (`Installer.bat`): try it, install it permanently, or restore Copilot, all from one menu in English, Spanish or Galician.
- Auto-detects the VS Code installation (user or system-wide setup); custom paths supported.
- Auto-start with Windows through a shortcut in the Startup folder.
- 100% local: no network access, no keyboard logging, no services.

## Requirements

- Windows 10 or 11.
- Visual Studio Code ([official installer](https://code.visualstudio.com/)).
- PowerShell and Windows Script Host, both included with Windows.

## Quick start

1. Download the repository (Code → Download ZIP) and extract it anywhere, or clone it.
2. Double-click **`Installer.bat`**.
3. Pick a language and choose:

| Option | What it does |
| --- | --- |
| **1. Try it now** | Starts the remap in a visible window for the current session only. Close the window to stop it. |
| **2. Install permanently** | Creates a shortcut in the Windows Startup folder and starts the remap now. It runs hidden at every sign-in. |
| **3. Restore Copilot** | Stops the running remap and removes the startup shortcut. Copilot goes back to normal. |

After installing, press the Copilot key to open VS Code.

> The project folder must stay where it is: the permanent install points to it. If you move it, run option 3 in the old location and reinstall from the new one.

## How it works

`CopilotToVSCode.ps1` installs a low-level keyboard hook (`WH_KEYBOARD_LL`) that intercepts the Copilot key (`vkCode 0x86`, F23). When pressed, it launches `Code.exe` and swallows the event so Windows never opens Copilot. It registers one launch per keystroke (no key repeat) and passes every other key through untouched.

`LanzadorCopilot.vbs` runs the script hidden; `Installer.bat` drives it and manages the Startup shortcut. The remap lives only while the PowerShell process runs — nothing persists in the system.

## Manual installation (advanced)

Without the installer:

```powershell
.\CopilotToVSCode.ps1                      # auto-detected VS Code
.\CopilotToVSCode.ps1 -CodePath "D:\Tools\VS Code\Code.exe"   # custom path
```

To auto-start with Windows, create a shortcut to `LanzadorCopilot.vbs` in the Startup folder (`Win + R` → `shell:startup`). Do not copy the `.vbs` itself there: it must stay next to the `.ps1` to find it.

To stop the remap at any time, end the corresponding `powershell.exe` process in Task Manager, sign out, or restart.

## Troubleshooting

| Symptom | Cause and fix |
| --- | --- |
| "Visual Studio Code was not found" | VS Code is not in a standard location. Reinstall it or pass `-CodePath` (see Manual installation). |
| The key does nothing | The script may not be running, or another app hooks the key. Check Task Manager for a `powershell.exe` running `CopilotToVSCode.ps1`. |
| Copilot still opens | The remap is not active. Start it with `Installer.bat` → option 1 or 2. |
| The window closes immediately | Run it in a visible window (`powershell -NoProfile -ExecutionPolicy Bypass -File .\CopilotToVSCode.ps1`) to read the error. |
| Two VS Code windows open | The remap is running twice (e.g. test session plus permanent install). Use option 3 to stop it, then start one instance. |

## Privacy and security

This project runs locally on your computer.

- No network requests, no data sent to external servers.
- No keyboard input is collected or stored: only the Copilot key is intercepted.
- No Windows Registry changes, no installed services.
- The permanent install is a plain shortcut in your user Startup folder — remove it anytime.

The launcher uses `-ExecutionPolicy Bypass` so PowerShell's execution policy does not block the script. This does not disable other Windows protections. The source code is short — reviewing it before running is recommended.

## Contributing

Bug reports and pull requests are welcome. See [CONTRIBUTING.md](CONTRIBUTING.md).

## Security

To report a vulnerability, see [SECURITY.md](SECURITY.md).

## License

Licensed under the [MIT License](LICENSE). Provided as-is, without warranties. Use at your own risk.
