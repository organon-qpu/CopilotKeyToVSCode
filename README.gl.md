# Copilot Key to VS Code

[![License: MIT](https://img.shields.io/badge/License-MIT-blue.svg)](LICENSE)
[![Platform](https://img.shields.io/badge/platform-Windows%2010%20%7C%2011-lightgrey)](#requisitos)

[English](README.md) · [Español](README.es.md) · [Galego](README.gl.md)

Remapea a **tecla Copilot** de Windows para abrir o **Visual Studio Code** em lugar do Microsoft Copilot. Un pequeno script de PowerShell e un instalador interactivo — sen editar rotas, sen tocar o Rexistro.

## Características

- A tecla Copilot abre VS Code; Windows nunca abre o Copilot.
- Instalador interactivo (`Installer.bat`): probalo, instalalo para sempre ou restaurar o Copilot, todo dende un menu en inglés, castelán ou galego.
- Deteuta automaticamente a instalación de VS Code (por usuario ou do sistema); admite rotas personalizadas.
- Inicio automático con Windows mediante un acceso directo no cartafol de inicio.
- 100% local: sen acceso a rede, sen rexistro de teclado, sen servizos.

## Requisitos

- Windows 10 ou 11.
- Visual Studio Code ([instalador oficial](https://code.visualstudio.com/)).
- PowerShell e Windows Script Host, incluídos no Windows.

## Inicio rápido

1. Descarrega o repositorio (Code → Download ZIP) e extrai-o onde queiras, ou clóao.
2. Fai duplo clique en **`Installer.bat`**.
3. Escolle un idioma e selecciona:

| Opción | Que fai |
| --- | --- |
| **1. Probar agora** | Inicia o remapeo nunha xanela visibel só para a sesión actual. Pecha a xanela para detero. |
| **2. Instalar para sempre** | Crea un acceso directo no cartafol de inicio de Windows e arrinca o remapeo xa. Execútese agochado en cada inicio de sesión. |
| **3. Restaurar Copilot** | Deter o remapeo en execución e elimina o acceso directo de inicio. O Copilot volve á normalidade. |

Tras instalalo, prime a tecla Copilot para abrir VS Code.

> O cartafol do projeto debe quedar onde está: a instalación permanente aponta a el. Se o moves, usa a opción 3 na localización antiga e reinstala dende a nova.

## Como funciona

`CopilotToVSCode.ps1` instala un hook de teclado de baixo nivel (`WH_KEYBOARD_LL`) que interceta a tecla Copilot (`vkCode 0x86`, F23). Ao prim-la, lança `Code.exe` e bloquea o evento para que Windows nunca abra o Copilot. Rexistra un lanzamento por pulsaçom (sen repetiçom) e deixa pasar todas as demais teclas sen as tocar.

`LanzadorCopilot.vbs` executa o script agochado; `Installer.bat` diríxeo e xestiona o acceso directo de inicio. O remapeo vive só mentres corre o proceso de PowerShell — nada persiste no sistema.

## Instalaçom manual (avanzado)

Sen o instalador:

```powershell
.\CopilotToVSCode.ps1                      # VS Code deteutado automaticamente
.\CopilotToVSCode.ps1 -CodePath "D:\Tools\VS Code\Code.exe"   # rota personalizada
```

Para que arrinque con Windows, crea un acceso directo a `LanzadorCopilot.vbs` no cartafol de inicio (`Win + R` → `shell:startup`). Nom copies o `.vbs` directamente: debe quedar xunto ao `.ps1` para atopalo.

Para deter o remapeo en calquera momento, finaliza o proceso `powershell.exe` correspondiente no Gestor de Tarefas, fecha a sessom ou reinicia.

## Solução de problemas

| Sintoma | Causa e soluçom |
| --- | --- |
| "Visual Studio Code was not found" | O VS Code nom está nunha localizaçom estándar. Reinstalao ou pasa `-CodePath` (ver Instalaçom manual). |
| A tecla nom fai nada | O script pode nom estar en execución, ou outra app interceta a tecla. Comprova no Gestor de Tarefas se hai un `powershell.exe` a executar `CopilotToVSCode.ps1`. |
| O Copilot segue a abrir-se | O remapeo nom está activo. Inícialo con `Installer.bat` → opção 1 ou 2. |
| A xanela fecha-se ao instante | Execútao nunha xanela visível (`powershell -NoProfile -ExecutionPolicy Bypass -File .\CopilotToVSCode.ps1`) para ler o erro. |
| Abrém-se dous xanelas de VS Code | O remapeo corre dúas veces (p. ex. sesion de proba máis instalaçom permanente). Usa a opção 3 para detero e arrinca uma soa instância. |

## Privacidade e segurança

Este projeto funciona localmente no teu equipamento.

- Sen pedidos de rede, sen envio de dados a servidores externos.
- Nom se recopila nem armazena nenhuma pulsaçom: só se interceta a tecla Copilot.
- Sen modifiçons do Rexistro de Windows, sen servizos instalados.
- A instalaçom permanente é um simple acesso directo no teu cartafol de início de usuário — elimínao quando queiras.

O lançador utiliza `-ExecutionPolicy Bypass` para que a política de execuçom do PowerShell nom bloqueie o script. Isto nom desativa as demais proteçons do Windows. O código-fonte é curto — recomenda-se revero antes de o executar.

## Contribuir

Os avisos de erros e os pull requests som bem-vindos. Consulta [CONTRIBUTING.md](CONTRIBUTING.md).

## Segurança

Para informar de uma vulnerabilidade, consulta [SECURITY.md](SECURITY.md).

## Licença

Sob a [licença MIT](LICENSE). Distribui-se tal qual, sem garantías. Usa-o baixo tua própria responsabilidade.
