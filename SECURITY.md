# Security Policy

## Reporting a vulnerability

Open a private security advisory via GitHub (Security → Report a vulnerability) or contact the repository owner directly. Please do not open a public issue for security reports.

## Scope

This project consists of local scripts that run in the current user's session:

- `CopilotToVSCode.ps1` — a low-level keyboard hook that intercepts the Copilot key and launches VS Code.
- `LanzadorCopilot.vbs` — a hidden launcher for the PowerShell script.
- `Installer.bat` — a menu that starts the remap, creates/removes a Startup-folder shortcut, and stops the remap.

Out of scope: vulnerabilities in Visual Studio Code, Microsoft Copilot, or Windows itself.

## Design guarantees

- No network access of any kind.
- No keyboard input is logged, stored, or forwarded. Only the Copilot key (vkCode 0x86) is intercepted; all other keys pass through untouched.
- No registry modifications and no installed services. The only persistence is a user-created shortcut in `%APPDATA%\Microsoft\Windows\Start Menu\Programs\Startup\`.
- No elevation: nothing in the project requires administrator rights.

## Known trade-off

The launcher invokes PowerShell with `-ExecutionPolicy Bypass`, which is required for unsigned local scripts. This affects only the execution policy of that single process, not the machine-wide policy.
