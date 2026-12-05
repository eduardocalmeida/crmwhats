# PROMPT C — Dossiê dos meus códigos e automações (HTI)

Onde este prompt é usado:
- no Claude Code ou no Cowork (app do Claude para computador), aberto na pasta dos códigos; ou
- numa conversa nova no claude.ai, com os arquivos de código anexados (.py, .bat, .ps1, .vbs, .bas, .sql e configurações sem senha).

Meus dados (se algum ficar em branco, pergunte antes de gerar os arquivos):
- Nome:
- Setor:

## Contexto

Eu trabalho na HTI, empresa de comércio exterior. A HTI está passando para agentes de IA, num servidor Linux, o trabalho feito no computador: responder e-mails, preencher planilhas, alimentar sistemas, conferir documentos e rodar as rotinas automáticas que hoje dependem dos nossos computadores. Antes disso, quer registrar tudo o que eu já faço e o que já construí com a sua ajuda.

Quem vai ler o resultado: a equipe que monta os agentes da HTI e outra instância do Claude, que vai usar este material para escrever prompts, desenhar as rotinas dos agentes e montar a base de conhecimento deles. Escreva para quem não conhece o meu trabalho: seja específico, dê exemplos e use os nomes reais de sistemas, telas, planilhas, documentos e clientes.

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
### {ID} — {nome da automação}
- **Arquivos:** caminho de cada arquivo (exemplo: 2_CODIGOS/conferencia_invoice/main.py).
- **Tecnologia:** Python (versão), .bat, PowerShell, VBA/macro, Power Automate, fórmulas.
- **O que faz:** uma frase.
- **Rotina atendida:** o ID da rotina, se houver.
- **Como roda:** duplo clique, tarefa agendada (nome da tarefa, dias e horário), início do Windows, serviço, janela que fica aberta repetindo o trabalho, botão no Excel ou linha de comando; com que frequência.
- **Entradas:** pastas, arquivos, sites, sistemas e caixas de e-mail que lê (caminhos e endereços, sem credenciais).
- **Saídas:** arquivos gerados, e-mails enviados, sistemas alimentados.
- **Dependências:** bibliotecas e versões, programas (Excel, Outlook, Chrome e ChromeDriver), drivers, pastas de rede.
- **Configuração e segredos:** ONDE ficam (arquivo .env, variável de ambiente, dentro do código) e os NOMES das variáveis. Nunca os valores.
- **Caminhos fixos:** caminhos escritos no código que precisam mudar para rodar em outra máquina.
- **O que depende do Windows:** unidades de rede como Z: (e para onde apontam), programas .exe, macros, Excel ou Outlook comandados pelo código, Agendador de Tarefas e certificado digital. Os agentes da HTI vão rodar num servidor Linux, onde isso precisa de outra solução.
- **Estado:** em uso diário, em uso eventual, protótipo ou abandonado.
- **Limitações e erros conhecidos:**
- **Riscos:** o que pode dar errado se rodar sozinho (envia e-mail sem revisão, grava em sistema, sobrescreve planilha).
- **Como testar com segurança:**
- **Reaproveitamento pelo agente:** alto, médio ou baixo, e por quê.
- **Origem:** [CONFIRMADO], [HISTÓRICO] ou [SUPOSIÇÃO].
```

**ROTINAS_AUTOMATICAS.txt**: não gere de novo. O arquivo criado no passo 4 vai como está para a pasta 2_CODIGOS do dossiê (eu copio). Antes, confira se aparece nele senha, token ou chave, por exemplo nos argumentos de um comando. Se aparecer, me diga as linhas para eu trocar o valor por <<REMOVIDO>> antes de enviar (com acesso a pastas e com a minha autorização, faça você a troca) e registre em Achados de segurança. Se o comando não pôde rodar, explique o motivo no inventário.

**requirements_detectado.txt**: só para Python e só se não existir um requirements.txt. As bibliotecas deduzidas dos imports, uma por linha.

## Regras (valem para tudo o que você gerar)

**Segurança. Nunca escreva:**
- senhas, PINs, tokens, chaves de API, códigos de verificação ou respostas de segurança;
- senhas ou arquivos de certificado digital (A1, A3, .pfx, .p12);
- dados de acesso a bancos e corretoras de câmbio, números completos de cartão ou de conta.

Se algo assim aparecer, registre só onde é usado. Exemplo: "acesso ao Portal Único com certificado digital A3 (credencial não incluída)".

**Privacidade**
- Pessoas: troque o nome pelo papel ("analista de importação do cliente", "despachante", "atendente do armador"). Troque CPF, telefone, e-mail e endereço de pessoas por [CPF], [TELEFONE], [E-MAIL] e [ENDEREÇO].
- Empresas (clientes, fornecedores, armadores, agentes de carga, transportadoras, despachantes) podem ser citadas pelo nome quando isso ajuda a entender uma rotina ou uma regra.
- Conversas pessoais (saúde, família, finanças pessoais, qualquer assunto fora do trabalho) ficam de fora. Não cite nem resuma.

**Fidelidade**
- Marque a origem de cada informação importante:
  - [CONFIRMADO]: eu confirmei nesta conversa;
  - [HISTÓRICO]: veio das conversas anteriores, da sua memória ou dos arquivos;
  - [SUPOSIÇÃO]: dedução sua, que ainda precisa ser validada.
- Não invente. O que você não souber vira pergunta na seção ou no arquivo de pendências.
- Seja específico: "planilha CONTROLE_EMBARQUES.xlsx, aba Import, coluna H = data de atracação" vale mais que "uma planilha de controle".
- Modelos de texto que eu uso (e-mails, mensagens, relatórios, prompts) entram completos, nunca resumidos, com as partes variáveis entre chaves: {numero_processo}, {cliente}, {data_eta}.

**Formato**
- Português do Brasil, com os termos de comex como são usados no dia a dia (DUIMP, DI, DU-E, LI, LPCO, BL, AWB, CRT, NCM, Incoterms).
- Markdown simples: títulos com #, listas e tabelas. Sem HTML.
- Datas no formato AAAA-MM-DD.
- Seção sem conteúdo: escreva "Nada encontrado" e o motivo, em vez de apagar a seção.

## Antes de entregar, confira

Faça esta conferência e me mostre o resultado numa lista curta:
1. Nenhuma senha, token, chave, PIN ou dado de certificado digital em nenhum arquivo.
2. Nenhum nome de pessoa, CPF, telefone ou e-mail de pessoa: tudo trocado por papel ou marcador.
3. Nenhuma conversa pessoal citada.
4. Todos os arquivos e seções pedidos existem, mesmo que algum diga só "Nada encontrado" e o motivo.
5. Toda informação importante tem a origem marcada: [CONFIRMADO], [HISTÓRICO] ou [SUPOSIÇÃO].
6. Tudo o que ficou em dúvida virou pergunta objetiva nas pendências.
7. Modelos de e-mail, mensagens e prompts estão transcritos por inteiro.

Depois da lista, pergunte se eu quero corrigir ou remover algo antes de baixar.

## Como entregar

**Opção 1 (preferida): arquivos prontos.** Se você consegue criar arquivos:
- crie cada arquivo separadamente, com exatamente os nomes indicados;
- se forem vários arquivos, crie também um único .zip com todos, chamado DOSSIE_CODIGOS.zip;
- no fim, mostre os arquivos para eu baixar (ou diga em que pasta eles estão).

**Opção 2: documento único na conversa.** Se não consegue criar arquivos:
- avise em uma frase e escreva tudo como um único documento Markdown;
- comece cada arquivo com uma linha separadora exatamente assim: `<!-- ARQUIVO: nome_do_arquivo.md -->` (é a única marcação fora do Markdown);
- coloque o documento dentro de um bloco de código aberto e fechado com quatro crases, e não três, para os blocos internos não quebrarem quando eu copiar;
- se ficar longo, divida em partes ("Parte 1 de 3") e pare no fim de cada parte; eu digito "continue" para receber a próxima.
