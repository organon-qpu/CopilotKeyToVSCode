# Copilot Key to VS Code

[![License: MIT](https://img.shields.io/badge/License-MIT-blue.svg)](LICENSE)
[![Platform](https://img.shields.io/badge/platform-Windows%2010%20%7C%2011-lightgrey)](#requisitos)

[English](README.md) · [Español](README.es.md) · [Galego](README.gl.md)

Remapea la **tecla Copilot** de Windows para abrir **Visual Studio Code** en lugar de Microsoft Copilot. Un pequeño script de PowerShell y un instalador interactivo — sin editar rutas, sin tocar el Registro.

## Características

- La tecla Copilot abre VS Code; Windows nunca abre Copilot.
- Instalador interactivo (`Installer.bat`): probarlo, instalarlo para siempre o restaurar Copilot, todo desde un menú en inglés, español o gallego.
- Detecta automáticamente la instalación de VS Code (por usuario o del sistema); admite rutas personalizadas.
- Inicio automático con Windows mediante un acceso directo en la carpeta de inicio.
- 100% local: sin acceso a red, sin registro de teclado, sin servicios.

## Requisitos

- Windows 10 u 11.
- Visual Studio Code ([instalador oficial](https://code.visualstudio.com/)).
- PowerShell y Windows Script Host, incluidos en Windows.

## Inicio rápido

1. Descarga el repositorio (Code → Download ZIP) y extráelo donde quieras, o clónalo.
2. Haz doble clic en **`Installer.bat`**.
3. Elige un idioma y selecciona:

| Opción | Qué hace |
| --- | --- |
| **1. Probar ahora** | Inicia el remapeo en una ventana visible solo para la sesión actual. Cierra la ventana para detenerlo. |
| **2. Instalar para siempre** | Crea un acceso directo en la carpeta de inicio de Windows y arranca el remapeo ya. Se ejecuta oculto en cada inicio de sesión. |
| **3. Restaurar Copilot** | Detiene el remapeo en ejecución y elimina el acceso directo de inicio. Copilot vuelve a la normalidad. |

Tras instalarlo, pulsa la tecla Copilot para abrir VS Code.

> La carpeta del proyecto debe quedarse donde está: la instalación permanente apunta a ella. Si la mueves, usa la opción 3 en la ubicación antigua y reinstala desde la nueva.

## Cómo funciona

`CopilotToVSCode.ps1` instala un hook de teclado de bajo nivel (`WH_KEYBOARD_LL`) que intercepta la tecla Copilot (`vkCode 0x86`, F23). Al pulsarla, lanza `Code.exe` y bloquea el evento para que Windows nunca abra Copilot. Registra un lanzamiento por pulsación (sin repetición) y deja pasar todas las demás teclas sin tocarlas.

`LanzadorCopilot.vbs` ejecuta el script oculto; `Installer.bat` lo dirige y gestiona el acceso directo de inicio. El remapeo vive solo mientras corre el proceso de PowerShell — nada persiste en el sistema.

## Instalación manual (avanzado)

Sin el instalador:

```powershell
.\CopilotToVSCode.ps1                      # VS Code detectado automáticamente
.\CopilotToVSCode.ps1 -CodePath "D:\Tools\VS Code\Code.exe"   # ruta personalizada
```

Para que arranque con Windows, crea un acceso directo a `LanzadorCopilot.vbs` en la carpeta de inicio (`Win + R` → `shell:startup`). No copies el `.vbs` directamente: debe quedarse junto al `.ps1` para encontrarlo.

Para detener el remapeo en cualquier momento, finaliza el proceso `powershell.exe` correspondiente en el Administrador de tareas, cierra la sesión o reinicia.

## Solución de problemas

| Síntoma | Causa y solución |
| --- | --- |
| "Visual Studio Code was not found" | VS Code no está en una ubicación estándar. Reinstálalo o pasa `-CodePath` (ver Instalación manual). |
| La tecla no hace nada | El script puede no estar en ejecución, u otra app intercepta la tecla. Comprueba en el Administrador de tareas si hay un `powershell.exe` ejecutando `CopilotToVSCode.ps1`. |
| Copilot se sigue abriendo | El remapeo no está activo. Inícialo con `Installer.bat` → opción 1 o 2. |
| La ventana se cierra al instante | Ejecútalo en una ventana visible (`powershell -NoProfile -ExecutionPolicy Bypass -File .\CopilotToVSCode.ps1`) para leer el error. |
| Se abren dos ventanas de VS Code | El remapeo corre dos veces (p. ej. sesión de prueba más instalación permanente). Usa la opción 3 para detenerlo y arranca una sola instancia. |

## Privacidad y seguridad

Este proyecto funciona localmente en tu equipo.

- Sin solicitudes de red, sin envío de datos a servidores externos.
- No se recopila ni almacena ninguna pulsación: solo se intercepta la tecla Copilot.
- Sin modificaciones del Registro de Windows, sin servicios instalados.
- La instalación permanente es un simple acceso directo en tu carpeta de inicio de usuario — elimínalo cuando quieras.

El lanzador utiliza `-ExecutionPolicy Bypass` para que la política de ejecución de PowerShell no bloquee el script. Esto no desactiva las demás protecciones de Windows. El código fuente es corto — se recomienda revisarlo antes de ejecutarlo.

## Contribuir

Los avisos de errores y los pull requests son bienvenidos. Consulta [CONTRIBUTING.md](CONTRIBUTING.md).

## Seguridad

Para informar de una vulnerabilidad, consulta [SECURITY.md](SECURITY.md).

## Licencia

Bajo la [licencia MIT](LICENSE). Se distribuye tal cual, sin garantías. Úsalo bajo tu propia responsabilidad.
