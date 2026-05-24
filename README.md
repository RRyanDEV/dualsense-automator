# 🎮 DualSense Automator

> ⚠️ **Aviso Importante:** Este script foi desenvolvido e testado **exclusivamente para o ambiente Windows**. Ele não é compatível com macOS ou Linux, pois depende de módulos nativos do PowerShell (`Get-PnpDevice`) e do gerenciamento de drivers específico da Microsoft.

Um script leve em PowerShell projetado para rodar silenciosamente em segundo plano no Windows e automatizar ações assim que um controle DualSense (PS5) é conectado. 

Atualmente, o script monitora a conexão física do controle (via cabo USB ou Bluetooth) e força a inicialização da **Steam no modo Big Picture**, resolvendo os problemas comuns do Windows com conexões "fantasmas" de pareamento Bluetooth.

## ✨ Funcionalidades
* **Monitoramento Leve:** Consumo de CPU praticamente zero (verificações a cada 3 segundos).
* **Filtro Anti-Fantasma:** Ignora instâncias inativas de pareamento Bluetooth (`BTHENUM`) e responde apenas à conexão de hardware real (`HIDClass`).
* **Integração Inteligente:** Detecta se a Steam já está em execução para usar o protocolo nativo (`steam://`) ou abrir o executável diretamente de forma limpa.

## 🚀 Como Usar

1. Baixe o script `automator.ps1` localizado na pasta `src/`.
2. Salve o arquivo em um diretório seguro no seu PC (ex: `C:\Scripts\automator.ps1`).
3. Abra o **Agendador de Tarefas** (`taskschd.msc`) no Windows.
4. Clique em **Criar Tarefa...** (Não use a Básica).
   - **Aba Geral:** Dê um nome (ex: `DualSense Automator`) e marque "Executar com privilégios mais altos".
   - **Aba Gatilhos/Disparadores:** Novo -> **Ao fazer logon**.
   - **Aba Ações:** Novo -> Iniciar um programa.
     - Programa/script: `powershell.exe`
     - Adicione argumentos: `-ExecutionPolicy Bypass -WindowStyle Hidden -File "C:\Seu\Caminho\Aqui\automator.ps1"`
   - **Aba Condições:** Desmarque "Iniciar a tarefa apenas se o computador estiver ligado à rede elétrica".
5. Salve e reinicie o PC, ou execute a tarefa manualmente. 

Pronto! Sempre que o seu DualSense for ligado, a Steam estará pronta.

## 🛠️ Tecnologias
* PowerShell
* Windows Management Instrumentation (Get-PnpDevice)