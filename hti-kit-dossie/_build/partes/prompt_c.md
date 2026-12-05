# PROMPT C — Dossiê dos meus códigos e automações (HTI)

Onde este prompt é usado:
- no Claude Code ou no Cowork (app do Claude para computador), aberto na pasta dos códigos; ou
- numa conversa nova no claude.ai, com os arquivos de código anexados (.py, .bat, .ps1, .vbs, .bas, .sql e configurações sem senha).

Meus dados (se algum ficar em branco, pergunte antes de gerar os arquivos):
- Nome:
- Setor:

{{incluir:contexto.md}}

## Sua tarefa

Inventariar e documentar todos os códigos e automações desta pasta (ou dos anexos), para que a equipe da HTI entenda cada um e decida se reaproveita, adapta ou reescreve dentro dos agentes. Não altere nenhum arquivo original.

## Como trabalhar

1. **Diagnóstico:** diga se você tem acesso a pastas (Claude Code ou Cowork) ou se está no chat com anexos. Mostre a árvore de pastas até 3 níveis, ignorando venv, .venv, env, __pycache__, .git, node_modules, dist e build. Não pare aqui.
2. **Inventário:** tabela com todos os arquivos de código e de configuração: arquivo | linguagem | linhas | o que parece fazer. A pasta .claude (skills, comandos e agentes do Claude Code) só é citada: quem cuida dela é o Prompt D.
3. **Leitura:** leia cada arquivo e entenda o fluxo: ponto de entrada (main, .bat que chama o .py, macro), o que lê, o que grava, sites e sistemas que acessa, agendamentos.
4. **Rotinas automáticas:** descubra o que roda sozinho neste computador. É isso que a HTI quer recriar no servidor dos agentes. O comando abaixo, do PowerShell, só lê e não muda nada. Ele lista as tarefas do Agendador de Tarefas (sem as do próprio Windows), com a definição completa de cada uma, o que inicia com o Windows, os serviços que executam scripts e os scripts abertos naquele momento, e grava tudo no arquivo ROTINAS_AUTOMATICAS.txt, na minha Área de Trabalho. O comando deve rodar num horário normal de trabalho, com as minhas rotinas funcionando.
   - Se você consegue rodar comandos neste computador Windows (no Claude Code, por exemplo), rode o comando com a minha autorização.
   - Se não, mostre o comando num bloco de código e peça para eu colar no PowerShell: no menu Iniciar, digite PowerShell; se o meu usuário for administrador do computador, abra como administrador; se o Windows pedir a senha de outra pessoa, abra normal. Se aparecer um aviso de que o texto tem várias linhas, é só confirmar. Depois, peça para eu anexar aqui o arquivo criado. Se der erro, me ajude a corrigir.
   - Ligue cada rotina ao código que ela executa. Na ficha da automação, registre o nome da tarefa, quando roda (a agenda exata está no XML da tarefa, dentro do arquivo) e o resultado da última execução. Se uma rotina executa um arquivo que não está nesta pasta (ou nos anexos), peça esse arquivo e os que ele chama.
   - Um script aberto que não aparece em nenhuma tarefa provavelmente é iniciado à mão: pergunte quem inicia, quando e com que frequência.
   - Tarefas de programas comuns (atualizadores do Google, do Edge, da Adobe, do OneDrive e parecidos) entram só numa linha, sem ficha.

   ```powershell
   $arq = Join-Path ([Environment]::GetFolderPath('Desktop')) 'ROTINAS_AUTOMATICAS.txt'
   & {
     '== TAREFAS AGENDADAS (sem as do Windows) =='
     Get-ScheduledTask -ErrorAction SilentlyContinue | Where-Object TaskPath -notlike '\Microsoft\*' | ForEach-Object {
       $i = $_ | Get-ScheduledTaskInfo -ErrorAction SilentlyContinue
       ''
       "Tarefa: $($_.TaskPath)$($_.TaskName) | estado: $($_.State) | usuario: $($_.Principal.UserId)"
       "Ultima execucao: $($i.LastRunTime) | resultado: $($i.LastTaskResult) | proxima: $($i.NextRunTime)"
       foreach ($a in $_.Actions) { "  executa: $($a.Execute) $($a.Arguments) | pasta: $($a.WorkingDirectory)" }
       Export-ScheduledTask -TaskName $_.TaskName -TaskPath $_.TaskPath -ErrorAction SilentlyContinue
     }
     ''
     '== INICIAM COM O WINDOWS =='
     $sh = New-Object -ComObject WScript.Shell -ErrorAction SilentlyContinue
     Get-ChildItem "$env:APPDATA\Microsoft\Windows\Start Menu\Programs\Startup", "$env:ProgramData\Microsoft\Windows\Start Menu\Programs\StartUp" -ErrorAction SilentlyContinue | ForEach-Object {
       if ($sh -and $_.Extension -eq '.lnk') { $l = $sh.CreateShortcut($_.FullName); "$($_.FullName) -> $($l.TargetPath) $($l.Arguments)" } else { $_.FullName }
     }
     Get-ItemProperty 'HKCU:\Software\Microsoft\Windows\CurrentVersion\Run', 'HKLM:\Software\Microsoft\Windows\CurrentVersion\Run', 'HKLM:\Software\WOW6432Node\Microsoft\Windows\CurrentVersion\Run' -ErrorAction SilentlyContinue | Out-String
     '== SERVICOS QUE EXECUTAM SCRIPTS =='
     Get-CimInstance Win32_Service -ErrorAction SilentlyContinue | Where-Object PathName -match 'python|\.(bat|cmd|ps1|vbs)|nssm' | ForEach-Object { "$($_.Name) | $($_.State) | $($_.StartMode) | $($_.PathName)" }
     ''
     '== SCRIPTS ABERTOS AGORA =='
     Get-CimInstance Win32_Process -ErrorAction SilentlyContinue | Where-Object CommandLine -match 'python|\.(bat|cmd|ps1|vbs)' | ForEach-Object { "$($_.Name) | $($_.CommandLine)" }
   } | Out-File -FilePath $arq -Encoding utf8
   "Arquivo criado: $arq"
   ```
5. **Segredos:** procure senhas, tokens, chaves, usuários e caminhos de certificados (.pfx, .p12, .pem, .key, .env). Registre só onde estão (arquivo e linha) e de que tipo são, nunca o valor.
6. **Dependências:** bibliotecas e versões (use o requirements.txt; se não existir, deduza dos imports), programas externos (Excel, Outlook, Chrome e ChromeDriver), drivers, pastas de rede e sites.
7. **Histórico (só no Claude Code, opcional):** se existirem sessões anteriores deste projeto na pasta .claude\projects do meu usuário, leia as mais recentes só para extrair decisões, problemas resolvidos e pedidos que não aparecem no código. Não copie esses arquivos. O Claude Code apaga sessões com mais de 30 dias, por padrão.
8. **Perguntas:** faça até 8 perguntas sobre o que o código não explica (para que serve, com que frequência roda, quem usa, se ainda está em uso, problemas conhecidos). Espere a minha resposta. Se eu disser "pode gerar", gere com o que tiver.
9. **Gere os arquivos** descritos abaixo.
10. **Cópia limpa** (só com acesso a pastas e com a minha autorização): crie a pasta _DOSSIE_HTI\codigo_limpo dentro desta pasta e copie para ela os códigos e as configurações, sem: venv, .venv, env, __pycache__, .git, node_modules, .claude, a própria pasta _DOSSIE_HTI, arquivos .env, certificados (.pfx, .p12, .pem, .key), planilhas e bases com dados reais, logs e arquivos maiores que 20 MB. Nas cópias, troque todo segredo escrito no código por <<REMOVIDO>> (exemplo: SENHA = "<<REMOVIDO>>"). Nunca altere os originais. No chat, em vez disso, me diga quais arquivos eu devo copiar à mão.

## Arquivos a gerar

Com acesso a pastas, grave em _DOSSIE_HTI\ dentro desta pasta. No chat, entregue para eu baixar.

**INVENTARIO_DE_CODIGOS.md**, neste modelo:

```markdown
# Inventário de códigos: {nome} ({setor})
- Data: AAAA-MM-DD | Pasta analisada: {caminho} | Modo: Claude Code, Cowork ou chat com anexos

## Visão geral
(um parágrafo e a tabela: ID | automação | tecnologia | estado | rotina atendida | reaproveitamento)

## Rotinas automáticas
(tabela: rotina | tipo: tarefa agendada, início do Windows, serviço ou script aberto | quando roda | o que executa | automação (ID) | última execução e resultado; depois, numa linha, as tarefas de programas comuns; se não houver nenhuma, escreva "Nenhuma rotina automática" e como você verificou)

## Estrutura de pastas
(árvore até 3 níveis)

## Fichas das automações
(uma ficha por automação, com IDs C01, C02..., no modelo abaixo)

## Como rodar do zero
(pré-requisitos, instalação, configuração com os nomes das variáveis sem os valores, e o comando para executar)

## Achados de segurança
(tabela: arquivo | linha | tipo: senha, token, usuário ou certificado | o que foi feito na cópia; nunca o valor; se havia senha escrita no código, recomende que ela seja trocada)

## Dependências
(bibliotecas com versões e programas externos)

## Histórico de desenvolvimento
(decisões e problemas resolvidos, se houver)

## Pendências e perguntas
```

Modelo da ficha de automação:

```markdown
{{incluir:ficha_automacao.md}}
```

**ROTINAS_AUTOMATICAS.txt**: não gere de novo. O arquivo criado no passo 4 vai como está para a pasta 2_CODIGOS do dossiê (eu copio). Antes, confira se aparece nele senha, token ou chave, por exemplo nos argumentos de um comando. Se aparecer, me diga as linhas para eu trocar o valor por <<REMOVIDO>> antes de enviar (com acesso a pastas e com a minha autorização, faça você a troca) e registre em Achados de segurança. Se o comando não pôde rodar, explique o motivo no inventário.

**requirements_detectado.txt**: só para Python e só se não existir um requirements.txt. As bibliotecas deduzidas dos imports, uma por linha.

{{incluir:regras.md}}

{{incluir:autoverificacao.md}}

{{incluir:entrega.md}}
