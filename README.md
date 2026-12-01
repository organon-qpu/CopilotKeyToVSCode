[English](#english) · [Español](#español) · [Galego](#galego)

---

## English
# Copilot Key to VS Code

A small PowerShell script that allows you to use the Windows Copilot key to open Visual Studio Code instead of Microsoft Copilot.

The project includes a VBS launcher to run the script in the background and allow it to start automatically when you sign in to Windows.

## Requirements

- Windows 10 or 11.
- Visual Studio Code installed.
- PowerShell and Windows Script Host, both included with Windows.

## Installation

### 1. Install Visual Studio Code

Download and install Visual Studio Code from its official website:

[https://code.visualstudio.com/](https://code.visualstudio.com/)

Install it normally using the official Windows installer.

### 2. Download the project

Download or clone this repository and place the files in a folder of your choice.

The required files are:

- `CopilotToVSCode.ps1`
- `lanzador.vbs` (the VBS launcher)

#### Configure the VBS launcher

Before running the launcher, you must update the path to the PowerShell script.

1. Right-click `lanzador.vbs` and select **Edit**.
2. Find the following line:

   ```vbscript
   WshShell.Run "powershell.exe -WindowStyle Hidden -ExecutionPolicy Bypass -File ""The path of your CopilotToVSCode.ps1""", 0, False
   ```

3. Replace `The path of your CopilotToVSCode.ps1` with the full path to your `CopilotToVSCode.ps1` file.

For example, if you placed the project in `C:\Users\YourUsername\Documents\CopilotKeyToVSCode`, the line should look like this:

```vbscript
WshShell.Run "powershell.exe -WindowStyle Hidden -ExecutionPolicy Bypass -File ""C:\Users\YourUsername\Documents\CopilotKeyToVSCode\CopilotToVSCode.ps1""", 0, False
```

Replace `YourUsername` with your Windows username and adjust the path to match the folder where you saved the script.

Save the file after making the changes.

**Important:** If you move the project to another folder, you must update the path in `lanzador.vbs` again.


### 3. Test the script

Run `lanzador.vbs`.

The script will start in the background. Press the Copilot key to open Visual Studio Code.

If you want the script to run automatically every time you sign in to Windows, continue to the next step.

## Automatically start with Windows

1. Press `Win + R` to open the Run dialog.
2. Type `shell:startup` and press Enter.
3. The Windows Startup folder will open.
4. Copy `lanzador.vbs` into that folder.

From your next sign-in onward, the launcher will automatically run the PowerShell script in the background.

To disable automatic startup, remove `lanzador.vbs` from the Startup folder.

## Stopping the script

To stop the script while it is running, open Windows Task Manager and terminate the corresponding PowerShell process.

You can also sign out or restart Windows.

## Privacy and security

This project runs locally on the user's computer.

- It does not make network requests or send information to external servers.
- It does not collect or store keyboard input.
- It only intercepts the keyboard events necessary to detect the Copilot key.
- It does not modify the Windows Registry or install additional services.
- The VBS launcher runs PowerShell in the background and enables automatic startup through the Windows Startup folder.

The launcher uses `-ExecutionPolicy Bypass` to prevent PowerShell's execution policy from blocking the script. This does not disable all Windows security protections.

It is recommended to review the source code before running it.

## License

This project is licensed under the MIT License. See the LICENSE file for details.

This project is provided as-is, without warranties. Use it at your own risk.

---
<details>
<summary>🇪🇸 Español ·  Galego</summary>

# ESPAÑOL

# Copilot Key to VS Code

Un pequeño script de PowerShell que permite utilizar la tecla Copilot de Windows para abrir Visual Studio Code en lugar de Microsoft Copilot.

El proyecto incluye un lanzador VBS para ejecutar el script en segundo plano y permitir que funcione automáticamente al iniciar sesión en Windows.

## Requisitos

- Windows 10 u 11.
- Visual Studio Code instalado.
- PowerShell y Windows Script Host, incluidos en Windows.

## Instalación

### 1. Instalar Visual Studio Code

Descarga e instala Visual Studio Code desde su página oficial:

[https://code.visualstudio.com/](https://code.visualstudio.com/)

Instálalo de la forma habitual, utilizando el instalador oficial para Windows.

### 2. Descargar el proyecto

Descarga o clona este repositorio y coloca los archivos en una carpeta de tu elección.

Los archivos necesarios son:

- `CopilotToVSCode.ps1`
- `lanzador.vbs` (el lanzador VBS)


#### Configurar el lanzador VBS

Antes de ejecutar el lanzador, debes actualizar la ruta del script de PowerShell.

1. Haz clic derecho en `lanzador.vbs` y selecciona **Editar**.
2. Busca la siguiente línea:

   ```vbscript
   WshShell.Run "powershell.exe -WindowStyle Hidden -ExecutionPolicy Bypass -File ""The path of your CopilotToVSCode.ps1""", 0, False
   ```

3. Sustituye `The path of your CopilotToVSCode.ps1` por la ruta completa de tu archivo `CopilotToVSCode.ps1`.

Por ejemplo, si has guardado el proyecto en `C:\Users\TuUsuario\Documents\CopilotKeyToVSCode`, la línea debería quedar así:

```vbscript
WshShell.Run "powershell.exe -WindowStyle Hidden -ExecutionPolicy Bypass -File ""C:\Users\TuUsuario\Documents\CopilotKeyToVSCode\CopilotToVSCode.ps1""", 0, False
```

Sustituye `TuUsuario` por tu nombre de usuario de Windows y adapta la ruta a la carpeta donde hayas guardado el script.

Guarda el archivo después de realizar los cambios.

**Importante:** Si mueves el proyecto a otra carpeta, tendrás que actualizar nuevamente la ruta en `lanzador.vbs`.

### 3. Probar el script

Ejecuta `lanzador.vbs`.

El script se iniciará en segundo plano. Pulsa la tecla Copilot para abrir Visual Studio Code.

Si quieres que el script funcione automáticamente cada vez que inicies sesión en Windows, continúa con el siguiente paso.

## Inicio automático con Windows

1. Pulsa `Win + R` para abrir la ventana Ejecutar.
2. Escribe `shell:startup` y pulsa Enter.
3. Se abrirá la carpeta de inicio de Windows.
4. Copia `lanzador.vbs` en esa carpeta.

A partir del siguiente inicio de sesión, el lanzador ejecutará automáticamente el script de PowerShell en segundo plano.

Para desactivar el inicio automático, elimina `lanzador.vbs` de la carpeta de inicio.

## Detener el script

Para detener el script mientras está funcionando, abre el Administrador de tareas de Windows y finaliza el proceso de PowerShell correspondiente.

También puedes cerrar la sesión o reiniciar Windows.

## Privacidad y seguridad

Este proyecto funciona localmente en el equipo del usuario.

- No realiza solicitudes de red ni envía información a servidores externos.
- No recopila ni almacena las pulsaciones del teclado.
- Solo intercepta los eventos de teclado necesarios para detectar la tecla Copilot.
- No modifica el Registro de Windows ni instala servicios adicionales.
- El lanzador VBS ejecuta PowerShell en segundo plano y permite el inicio automático mediante la carpeta de inicio de Windows.

El lanzador utiliza `-ExecutionPolicy Bypass` para evitar que la política de ejecución de PowerShell bloquee el script. Esto no desactiva todas las protecciones de Windows.

Se recomienda revisar el código fuente antes de ejecutarlo.

## Licencia

Este proyecto está bajo la licencia MIT. Consulta el archivo LICENSE para más información.

Este proyecto se distribuye tal cual, sin garantías. Úsalo bajo tu propia responsabilidad

---

# GALEGO

# Copilot Key to VS Code

Um pequeno script de PowerShell que permite utilizar a tecla Copilot do Windows para abrir o Visual Studio Code em lugar do Microsoft Copilot.

O projeto inclui um lançador VBS para executar o script em segundo plano e permitir que funcione automaticamente ao iniciar sessom no Windows.

## Requisitos

- Windows 10 ou 11.
- Visual Studio Code instalado.
- PowerShell e Windows Script Host, incluídos no Windows.

## Instalaçom

### 1. Instalar o Visual Studio Code

Descarrega e instala o Visual Studio Code dende a sua página oficial:

[https://code.visualstudio.com/](https://code.visualstudio.com/)

Instala-o da forma habitual, utilizando o instalador oficial para Windows.

### 2. Descarregar o projeto

Descarrega ou clona este repositório e coloca os ficheiros num cartafol da tua escolha.

Os ficheiros necessários som:

- `CopilotToVSCode.ps1`
- `lanzador.vbs` (o lançador VBS)


#### Configurar o lançador VBS

Antes de executar o lançador, deves atualizar a rota do script de PowerShell.

1. Fai clique direito em `lanzador.vbs` e seleciona **Editar**.
2. Procura a seguinte linha:

   ```vbscript
   WshShell.Run "powershell.exe -WindowStyle Hidden -ExecutionPolicy Bypass -File ""The path of your CopilotToVSCode.ps1""", 0, False
   ```

3. Substitui `The path of your CopilotToVSCode.ps1` pola rota completa do teu ficheiro `CopilotToVSCode.ps1`.

Por exemplo, se guarda-che o projeto em `C:\Users\TeuUsuario\Documents\CopilotKeyToVSCode`, a linha deveria ficar assim:

```vbscript
WshShell.Run "powershell.exe -WindowStyle Hidden -ExecutionPolicy Bypass -File ""C:\Users\TeuUsuario\Documents\CopilotKeyToVSCode\CopilotToVSCode.ps1""", 0, False
```

Substitui `TeuUsuario` polo teu nome de utilizador do Windows e adapta a rota ao cartafol onde gardache o script.

Guarda o ficheiro depois de realizar as alterações.

**Importante:** Se moveres o projeto para outro cartafol, terás de atualizar novamente a rota em `lanzador.vbs`.

### 3. Testar o script

Executa `lanzador.vbs`.

O script iniciará-se- em segundo plano. Prime a tecla Copilot para abrir o Visual Studio Code.

Se queres que o script funcione automaticamente cada vez que iniciares sessom no Windows, continua com o seguinte passo.

## Início automático com o Windows

1. Prime `Win + R` para abrir a janela Executar.
2. Escreve `shell:startup` e prime Enter.
3. Abrirá-se o cartafol de início do Windows.
4. Copia `lanzador.vbs` nesse cartafol.

A partir do seguinte início de sessom, o lançador executará automaticamente o script de PowerShell em segundo plano.

Para desativar o início automático, elimina `lanzador.vbs` do cartafol de início.

## Deter o script

Para deter o script enquanto está a funcionar, abre o Gestor de Tarefas do Windows e finaliza o processo de PowerShell correspondente.

Também podes fechar a sessom ou reiniciar o Windows.

## Privacidade e segurança

Este projeto funciona localmente no equipamento do utilizador.

- Nom realiza pedidos de rede nem envia informaçom a servidores externos.
- Nom recopila nem armazena as pulsaçons do teclado.
- Só interceta os eventos de teclado necessários para detetar a tecla Copilot.
- Nom modifica o Registo do Windows nem instala serviços adicionais.
- O lançador VBS executa o PowerShell em segundo plano e permite o início automático mediante o cartafol de início do Windows.

O lançador utiliza `-ExecutionPolicy Bypass` para evitar que a política de execuçom do PowerShell bloqueie o script. Isto nom desativa todas as proteçons do Windows.

Recomenda-se rever o código-fonte antes de o executar.

## Licença

Este projeto está sob a licença MIT. Consulta o ficheiro LICENSE para mais informaçom.
Este projecto distribue-se tal qual, sem garantías. Usa-o baixo tua própria responsabilidade.
</details>


---




