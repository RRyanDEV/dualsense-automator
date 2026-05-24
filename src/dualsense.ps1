$controleConectado = $false

while ($true) {
    # Filtra os IDs da Sony/DualSense, exige status OK e REJEITA os fantasmas de pareamento Bluetooth (BTHENUM)
    $dualsense = Get-PnpDevice -PresentOnly -ErrorAction SilentlyContinue | Where-Object { 
        $_.InstanceId -match "054C" -and 
        $_.InstanceId -match "0CE6" -and 
        $_.InstanceId -notmatch "BTHENUM" -and 
        $_.Status -eq "OK" 
    }

    if ($dualsense -and -not $controleConectado) {
        # Controle detectado!
        $controleConectado = $true
        
        # Verifica se o processo da Steam ja esta rodando/ativo
        $steamRodando = Get-Process -Name "steam" -ErrorAction SilentlyContinue
        
        if ($steamRodando) {
            # Steam aberta: força a abertura do Big Picture
            Start-Process "steam://open/bigpicture"
        } else {
            # Steam fechada: Executa o (.exe) diretamente com o argumento para abrir o Big Picture
            Start-Process -FilePath "C:\Program Files (x86)\Steam\Steam.exe" -ArgumentList "-bigpicture"
        }
    }
    elseif (-not $dualsense -and $controleConectado) {
        # O controle fisico foi desligado/desconectado.
        $controleConectado = $false
    }
    
    # Pausa de 3 segundos (PS: Pode alterar o tempo que o scrit verifica esse processo)
    Start-Sleep -Seconds 3 
}