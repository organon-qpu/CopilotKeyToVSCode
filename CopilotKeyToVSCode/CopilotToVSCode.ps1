Add-Type @'
using System;
using System.Diagnostics;
using System.Runtime.InteropServices;

public class CopilotToVSCode {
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
            
            // 134 en decimal equivale a 0x86 en hexadecimal (F23)
            if (key.vkCode == 134) {
                if (wParam == (IntPtr)0x100 || wParam == (IntPtr)0x104) { // WM_KEYDOWN
                    if (!pressed) {
                        pressed = true;
                        try {
                            Process.Start(new ProcessStartInfo {
                                FileName = Environment.GetFolderPath(Environment.SpecialFolder.LocalApplicationData) + @"\Programs\Microsoft VS Code\Code.exe",
                                UseShellExecute = true
                            });
                        } catch {}
                    }
                    return (IntPtr)1; // Devuelve 1 para bloquear la tecla y que Windows no abra Copilot
                }
                if (wParam == (IntPtr)0x101 || wParam == (IntPtr)0x105) { // WM_KEYUP
                    pressed = false;
                    return (IntPtr)1; // Bloquea también la liberación de la tecla
                }
            }
        }
        return CallNextHookEx(hook, code, wParam, lParam);
    }

    public static void Start() {
        hook = SetWindowsHookEx(13, callback, GetModuleHandle(Process.GetCurrentProcess().MainModule.ModuleName), 0);
        Console.WriteLine("Hook activo: Pulsa Copilot para abrir VS Code.");
        Console.WriteLine("Cierra esta ventana en la X para detener el script.");
        
        MSG msg;
        while (GetMessage(out msg, IntPtr.Zero, 0, 0) > 0) { }
    }
}
'@

[CopilotToVSCode]::Start()