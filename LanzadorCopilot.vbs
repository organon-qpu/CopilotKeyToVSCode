' Launcher for CopilotToVSCode.ps1
' Runs the PowerShell script hidden. It resolves its own folder, so no
' manual path editing is needed: keep this file next to CopilotToVSCode.ps1.
'
' To start it with Windows, run Installer.bat and choose the permanent
' install option (it creates a shortcut in the Windows Startup folder).
' Do NOT copy this file into the Startup folder: it must stay next to
' CopilotToVSCode.ps1 to find it.

Set fso = CreateObject("Scripting.FileSystemObject")
Set WshShell = CreateObject("WScript.Shell")

scriptPath = fso.GetParentFolderName(WScript.ScriptFullName) & "\CopilotToVSCode.ps1"

WshShell.Run "powershell.exe -WindowStyle Hidden -ExecutionPolicy Bypass -File """ & scriptPath & """", 0, False
