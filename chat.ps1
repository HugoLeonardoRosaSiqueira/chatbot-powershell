[Console]::OutputEncoding = [System.Text.Encoding]::UTF8

Clear-Host
Write-Host "Ola! Bem-vindo ao Chatbot PowerShell!" -ForegroundColor Green
Write-Host "Digite 'sair' para encerrar o chat." -ForegroundColor Yellow

do {
    $mensagem = Read-Host "Voce"
    $mensagem = $mensagem.ToLower().Trim()

    if ($mensagem -eq "sair") {
        break
    }

    if ($mensagem -match "oque.*powershell") {
        Write-Host "bot: PowerShell e uma linguagem de automacao de tarefas e shell da Microsoft." -ForegroundColor Cyan
    }
    elseif ($mensagem -match "criar.*arquivo") {
        Write-Host "bot: Use New-Item -Path 'nome.txt' -ItemType File para criar um arquivo." -ForegroundColor Cyan
    }
    elseif ($mensagem -match "deletar.*arquivo") {
        Write-Host "bot: Use Remove-Item 'nome.txt' para deletar um arquivo." -ForegroundColor Cyan
    }
    elseif ($mensagem -match "listar.*arquivos") {
        Write-Host "bot: Use Get-ChildItem ou 'ls' para listar arquivos no diretorio." -ForegroundColor Cyan
    }
    elseif ($mensagem -match "copiar.*arquivo") {
        Write-Host "bot: Use Copy-Item 'origem.txt' -Destination 'destino.txt' para copiar arquivos." -ForegroundColor Cyan
    }
    elseif ($mensagem -match "mover.*arquivo") {
        Write-Host "bot: Use Move-Item 'origem.txt' -Destination 'nova_pasta\\origem.txt' para mover arquivos." -ForegroundColor Cyan
    }
    elseif ($mensagem -match "limpar.*tela") {
        Write-Host "bot: Use Clear-Host para limpar a tela do PowerShell." -ForegroundColor Cyan
    }
    elseif ($mensagem -match "ver.*data|hora") {
        Write-Host "bot: Use Get-Date para ver a data e hora atuais." -ForegroundColor Cyan
    }
    elseif ($mensagem -match "ver.*ip|endereco") {
        Write-Host "bot: Use ipconfig para ver o endereco IP da maquina." -ForegroundColor Cyan
    }
    elseif ($mensagem -match "sair.*powershell") {
        Write-Host "bot: Use exit para sair do PowerShell." -ForegroundColor Cyan
    }
    elseif ($mensagem -match "ajuda|comandos") {
        Write-Host "bot: Posso responder sobre criacao, delecao, copia, movimento de arquivos, data, ip e mais." -ForegroundColor Cyan
    }
    else {
        Write-Host "bot: Ainda nao sei responder isso, mas estou aprendendo." -ForegroundColor DarkGray
    }

} while ($true)

Write-Host "Chat encerrado. Ate logo!" -ForegroundColor Green