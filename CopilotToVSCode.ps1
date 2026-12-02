<#
.SYNOPSIS
    Maps the Windows Copilot key (F23) to launch Visual Studio Code.

.DESCRIPTION
    Installs a low-level keyboard hook (WH_KEYBOARD_LL) that intercepts the
    Copilot key and launches Visual Studio Code instead of Microsoft Copilot.
    The key press is swallowed so Windows never opens Copilot.

    The script runs until the PowerShell process is terminated. Use the
    included LanzadorCopilot.vbs to run it hidden and/or at Windows startup.

.PARAMETER CodePath
    Optional full path to Code.exe. If omitted, the script auto-detects it
    in the usual installation locations (user setup, system-wide setup).

.EXAMPLE
    .\CopilotToVSCode.ps1
    .\CopilotToVSCode.ps1 -CodePath "D:\Tools\VS Code\Code.exe"

.NOTES
    Local-only: no network access, no keyboard logging, no registry changes.
#>
param(
    [string]$CodePath
)

$ErrorActionPreference = 'Stop'

# --- Resolve Visual Studio Code executable ----------------------------------

$knownLocations = @(
    (Join-Path $env:LOCALAPPDATA 'Programs\Microsoft VS Code\Code.exe'),
    "$env:ProgramFiles\Microsoft VS Code\Code.exe",
    "${env:ProgramFiles(x86)}\Microsoft VS Code\Code.exe"
)

if (-not $CodePath) {
    foreach ($candidate in $knownLocations) {
        if (Test-Path $candidate) { $CodePath = $candidate; break }
    }
}

if (-not ($CodePath -and (Test-Path $CodePath))) {
    Write-Error "Visual Studio Code was not found. Install it from https://code.visualstudio.com/ or pass its path: -CodePath 'C:\...\Code.exe'"
    exit 1
}

# --- Keyboard hook -----------------------------------------------------------

Add-Type @'
using System;
using System.Diagnostics;
using System.Runtime.InteropServices;

public class CopilotToVSCode {
    public static string CodePath;

    [DllImport("user32.dll")]
    static extern IntPtr SetWindowsHookEx(int id, HookProc callback, IntPtr module, uint threadId);

    [DllImport("user32.dll")]
    static extern IntPtr CallNextHookEx(IntPtr hook, int code, IntPtr wParam, IntPtr lParam);

    [DllImport("kernel32.dll")]
    static extern IntPtr GetModuleHandle(string name);

    [DllImport("user32.dll")]
    static extern sbyte GetMessage(out MSG lpMsg, IntPtr hWnd, uint wMsgFilterMin, uint wMsgFilterMax);

    struct MSG {
        public IntPtr hwnd; public uint message; public IntPtr wParam;
        public IntPtr lParam; public uint time; public int pt_x; public int pt_y;
    }

    [StructLayout(LayoutKind.Sequential)]
    struct KBDLLHOOKSTRUCT {
        public uint vkCode, scanCode, flags, time;
        public IntPtr extra;
    }

    delegate IntPtr HookProc(int code, IntPtr wParam, IntPtr lParam);
    static HookProc callback = Hook;
    static IntPtr hook;
    static bool pressed = false;

    static IntPtr Hook(int code, IntPtr wParam, IntPtr lParam) {
        if (code >= 0) {
            var key = Marshal.PtrToStructure<KBDLLHOOKSTRUCT>(lParam);

            // 134 decimal = 0x86 hex: the Copilot key (F23)
            if (key.vkCode == 134) {
                if (wParam == (IntPtr)0x100 || wParam == (IntPtr)0x104) { // WM_KEYDOWN
                    if (!pressed) {
                        pressed = true;
                        try {
                            Process.Start(new ProcessStartInfo {
                                FileName = CodePath,
                                UseShellExecute = true
                            });
                        } catch {}
                    }
                    return (IntPtr)1; // Block the key so Windows does not open Copilot
                }
                if (wParam == (IntPtr)0x101 || wParam == (IntPtr)0x105) { // WM_KEYUP
                    pressed = false;
                    return (IntPtr)1;
                }
            }
        }
        return CallNextHookEx(hook, code, wParam, lParam);
    }

    public static void Start() {
        hook = SetWindowsHookEx(13, callback, GetModuleHandle(Process.GetCurrentProcess().MainModule.ModuleName), 0);
        Console.WriteLine("Hook active: press the Copilot key to open VS Code./Gancho activo: pulsa la tecla Copilot/Gancho ativo: preme a tecla Copilot");
        Console.WriteLine("Stop the script by ending this PowerShell process./Cierra el script para acabar con el proceso/Fecha o script para acabar o processo");

        MSG msg;
        while (GetMessage(out msg, IntPtr.Zero, 0, 0) > 0) { }
    }
}
'@

[CopilotToVSCode]::CodePath = $CodePath
[CopilotToVSCode]::Start()
