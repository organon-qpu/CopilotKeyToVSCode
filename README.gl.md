# Copilot Key to VS Code

[![License: MIT](https://img.shields.io/badge/License-MIT-blue.svg)](LICENSE)
[![Platform](https://img.shields.io/badge/platform-Windows%2010%20%7C%2011-lightgrey)](#requisitos)

[English](README.md) · [Español](README.es.md) · [Galego](README.gl.md)

Remapeia a **tecla Copilot** de Windows para abrir o **Visual Studio Code** em lugar do Microsoft Copilot. Um pequeno script de PowerShell e um instalador interativo — sem editar rotas, sem tocar o Registo.

## Características

- A tecla Copilot abre VS Code; Windows nunca abre o Copilot.
- Instalador interativo (`Installer.bat`): prová-lo, instalá-lo para sempre ou restaurar o Copilot, todo desde um menu em inglês, castelhano ou galego.
- Deteta automaticamente a instalaçom de VS Code (por usuário ou do sistema); admite rotas personalizadas.
- Início automático com Windows mediante um acesso direto no cartafol de início.
- 100% local: sem acesso a rede, sem registo de teclado, sem serviços.

## Requisitos

- Windows 10 ou 11.
- Visual Studio Code ([instalador oficial](https://code.visualstudio.com/)).
- PowerShell e Windows Script Host, incluídos no Windows.

## Início rápido

1. Descarrega o repositório (Code → Download ZIP) e extrai-o onde queiras, ou clona-o.
2. Fai duplo clique em **`Installer.bat`**.
3. Escolhe um idioma e seleciona:

| Opçom | Que fai |
| --- | --- |
| **1. Provar agora** | Inicia o remapeio numa janela visível só para a sessom atual. Fecha a janela para detê-lo. |
| **2. Instalar para sempre** | Cria um acesso direto no cartafol de início de Windows e arranca o remapeio já. Executa-se agochado em cada início de sessom. |
| **3. Restaurar Copilot** | Detém o remapeio em execuçom e elimina o acesso direto de início. O Copilot volta à normalidade. |

Tras instalá-lo, prime a tecla Copilot para abrir VS Code.

> O cartafol do projeto deve ficar onde está: a instalaçom permanente aponta a ele. Se o moves, usa a opçom 3 na localizaçom antiga e reinstala desde a nova.

## Como funciona

`CopilotToVSCode.ps1` instala um hook de teclado de baixo nível (`WH_KEYBOARD_LL`) que interceta a tecla Copilot (`vkCode 0x86`, F23). Ao primi-la, lança `Code.exe` e bloqueia o evento para que Windows nunca abra o Copilot. Regista um lançamento por pulsaçom (sem repetiçom) e deixa passar todas as demais teclas sem as tocar.

`LanzadorCopilot.vbs` executa o script agochado; `Installer.bat` dirige-o e gestiona o acesso direto de início. O remapeio vive só mentres corre o processo de PowerShell — nada persiste no sistema.

## Instalaçom manual (avançado)

Sem o instalador:

```powershell
.\CopilotToVSCode.ps1                      # VS Code detetado automaticamente
.\CopilotToVSCode.ps1 -CodePath "D:\Tools\VS Code\Code.exe"   # rota personalizada
```

Para que arranque com Windows, cria um acesso direto a `LanzadorCopilot.vbs` no cartafol de início (`Win + R` → `shell:startup`). Nom copies o `.vbs` directamente: debe quedar junto ao `.ps1` para atopá-lo.

Para deter o remapeo em qualquer momento, finaliza o processo `powershell.exe` correspondente no Gestor de Tarefas, fecha a sessom ou reinicia.

## Soluçom de problemas

| Sintoma | Causa e soluçom |
| --- | --- |
| "Visual Studio Code was not found" | O VS Code nom está numa localizaçom estándar. Reinstala-o ou passa `-CodePath` (ver Instalaçom manual). |
| A tecla nom fai nada | O script pode nom estar em execuçom, ou outra app interceta a tecla. Comprova no Gestor de Tarefas se hai um `powershell.exe` a executar `CopilotToVSCode.ps1`. |
| O Copilot segue a abrir-se | O remapeio nom está ativo. Inicia-o com `Installer.bat` → opçom 1 ou 2. |
| A janela fecha-se ao instante | Executa-o numa janela visível (`powershell -NoProfile -ExecutionPolicy Bypass -File .\CopilotToVSCode.ps1`) para ler o erro. |
| Abrem-se duas janelas de VS Code | O remapeio corre duas vezes (p. ex. sessom de prova mais instalaçom permanente). Usa a opçom 3 para detê-lo e arranca uma só instância. |

## Privacidade e segurança

Este projeto funciona localmente no teu equipamento.

- Sem pedidos de rede, sem envio de dados a servidores externos.
- Nom se recopila nem armazena nenhuma pulsaçom: só se interceta a tecla Copilot.
- Sem modificaçons do Registo de Windows, sem servizos instalados.
- A instalaçom permanente é um simples acesso direto no teu cartafol de início de usuário — elimina-o quando queiras.

O lançador utiliza `-ExecutionPolicy Bypass` para que a política de execuçom do PowerShell nom bloqueie o script. Isto nom desativa as demais proteçons do Windows. O código-fonte é curto — recomenda-se revê-lo antes de o executar.

## Contribuir

Os avisos de erros e os pull requests som bem-vindos. Consulta [CONTRIBUTING.md](CONTRIBUTING.md).

## Segurança

Para informar de uma vulnerabilidade, consulta [SECURITY.md](SECURITY.md).

## Licença

Sob a [licença MIT](LICENSE). Distribui-se tal qual, sem garantias. Usa-o baixo tua própria responsabilidade.
