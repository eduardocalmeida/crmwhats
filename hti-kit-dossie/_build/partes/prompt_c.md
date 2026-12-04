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
4. **Segredos:** procure senhas, tokens, chaves, usuários e caminhos de certificados (.pfx, .p12, .pem, .key, .env). Registre só onde estão (arquivo e linha) e de que tipo são, nunca o valor.
5. **Dependências:** bibliotecas e versões (use o requirements.txt; se não existir, deduza dos imports), programas externos (Excel, Outlook, Chrome e ChromeDriver), drivers, pastas de rede e sites.
6. **Histórico (só no Claude Code, opcional):** se existirem sessões anteriores deste projeto na pasta .claude\projects do meu usuário, leia as mais recentes só para extrair decisões, problemas resolvidos e pedidos que não aparecem no código. Não copie esses arquivos. O Claude Code apaga sessões com mais de 30 dias, por padrão.
7. **Perguntas:** faça até 8 perguntas sobre o que o código não explica (para que serve, com que frequência roda, quem usa, se ainda está em uso, problemas conhecidos). Espere a minha resposta. Se eu disser "pode gerar", gere com o que tiver.
8. **Gere os arquivos** descritos abaixo.
9. **Cópia limpa** (só com acesso a pastas e com a minha autorização): crie a pasta _DOSSIE_HTI\codigo_limpo dentro desta pasta e copie para ela os códigos e as configurações, sem: venv, .venv, env, __pycache__, .git, node_modules, .claude, a própria pasta _DOSSIE_HTI, arquivos .env, certificados (.pfx, .p12, .pem, .key), planilhas e bases com dados reais, logs e arquivos maiores que 20 MB. Nas cópias, troque todo segredo escrito no código por <<REMOVIDO>> (exemplo: SENHA = "<<REMOVIDO>>"). Nunca altere os originais. No chat, em vez disso, me diga quais arquivos eu devo copiar à mão.

## Arquivos a gerar

Com acesso a pastas, grave em _DOSSIE_HTI\ dentro desta pasta. No chat, entregue para eu baixar.

**INVENTARIO_DE_CODIGOS.md**, neste modelo:

```markdown
# Inventário de códigos: {nome} ({setor})
- Data: AAAA-MM-DD | Pasta analisada: {caminho} | Modo: Claude Code, Cowork ou chat com anexos

## Visão geral
(um parágrafo e a tabela: ID | automação | tecnologia | estado | rotina atendida | reaproveitamento)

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

**requirements_detectado.txt**: só para Python e só se não existir um requirements.txt. As bibliotecas deduzidas dos imports, uma por linha.

{{incluir:regras.md}}

{{incluir:autoverificacao.md}}

{{incluir:entrega.md}}
