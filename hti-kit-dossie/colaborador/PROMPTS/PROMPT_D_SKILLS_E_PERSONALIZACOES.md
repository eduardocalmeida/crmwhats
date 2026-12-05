# PROMPT D — Minhas skills e personalizações do Claude (HTI)

Onde este prompt é usado:
- numa conversa nova no claude.ai ou no app do Claude, fora de projetos, com as minhas skills anexadas (baixadas em Customize › Skills: clique na skill, depois no botão … ao lado da chave › Download);
- e também no Claude Code, se eu uso, para as skills, os comandos, os agentes e as memórias guardados no meu computador.

Meus dados (se algum ficar em branco, pergunte antes de gerar os arquivos):
- Nome:
- Setor:

## Contexto

Eu trabalho na HTI, empresa de comércio exterior. A HTI está passando para agentes de IA, num servidor Linux, o trabalho feito no computador: responder e-mails, preencher planilhas, alimentar sistemas, conferir documentos e rodar as rotinas automáticas que hoje dependem dos nossos computadores. Antes disso, quer registrar tudo o que eu já faço e o que já construí com a sua ajuda.

Quem vai ler o resultado: a equipe que monta os agentes da HTI e outra instância do Claude, que vai usar este material para escrever prompts, desenhar as rotinas dos agentes e montar a base de conhecimento deles. Escreva para quem não conhece o meu trabalho: seja específico, dê exemplos e use os nomes reais de sistemas, telas, planilhas, documentos e clientes.

## Sua tarefa

Reunir e documentar todas as skills que eu criei, enviei ou adaptei, e as personalizações que ensinam você a trabalhar do meu jeito: instruções, memória, estilos, conectores e, no Claude Code, arquivos CLAUDE.md, comandos e agentes. As skills são o que a equipe da HTI aproveita mais rápido nos agentes: quero cada uma completa, entendida e sem segredos. Não altere nenhum arquivo original.

## Como trabalhar

1. **Diagnóstico** (até 5 linhas): onde você está rodando (claude.ai, Claude Code ou Cowork); se vê a lista de skills disponíveis nesta conversa; quantos arquivos de skill eu anexei; se consegue abrir arquivos .zip e criar arquivos para eu baixar; se tem acesso a pastas do meu computador. Não pare aqui.
2. **Lista de skills:** monte a tabela de todas as skills disponíveis para você (nome e descrição) e classifique cada uma pela origem: minha (criada ou enviada por mim), compartilhada comigo por um colega, da organização (HTI), da Anthropic (as que já vêm no Claude, como as de documentos, planilhas, apresentações e PDF) ou de plugin. Na dúvida, pergunte. Ignore a skill dossie-hti, que é deste kit.
3. **Arquivos das minhas skills:**
   - No claude.ai: confira se cada skill minha veio anexada. Se faltar alguma, diga quais faltam e como baixar (Customize › Skills, ou o endereço claude.ai/customize/skills; clique na skill, depois no botão … ao lado da chave › Download) e espere eu anexar. Se não der para baixar, documente com o que você consegue ver dela. Abra cada anexo (.zip ou .skill) e leia todos os arquivos.
   - No Claude Code: procure em ~/.claude/skills (a subpasta synced traz cópias das skills do claude.ai), ~/.claude/commands e ~/.claude/agents; e, nas pastas de projeto que eu indicar, em .claude/skills, .claude/commands e .claude/agents. Comandos e agentes entram também: são instruções prontas, como as skills.
   - No Cowork: liste os plugins e as skills disponíveis na sessão; os que eu criei, documente e, se tiver acesso aos arquivos, copie.
   - Skills de colegas, da HTI, da Anthropic e de plugins de terceiros: não copie; registre só na tabela das skills que eu uso.
4. **Leitura:** para cada skill minha, entenda o que faz, quando é acionada, o passo a passo, os scripts, modelos e referências, as dependências e os conectores, e a qual rotina do meu trabalho atende. Se puder buscar nas minhas conversas anteriores, veja como e com que frequência eu uso cada uma e o que costuma dar errado.
5. **Segredos e dados pessoais:** procure em todos os arquivos das skills senhas, tokens, chaves, certificados, dados de pessoas (nome, CPF, telefone, e-mail) e dados reais de clientes. Registre só onde estão (arquivo e linha) e de que tipo são, nunca o valor.
6. **Personalizações:** registre o que você consegue ver e me pergunte o resto: as minhas preferências e instruções pessoais nas configurações do Claude (texto literal, só a parte de trabalho); o que você guarda na memória sobre o meu trabalho; os estilos que eu criei; os conectores ligados (Gmail, Google Drive, Agenda e outros) e para que eu uso cada um. No Claude Code, também: o ~/.claude/CLAUDE.md e os CLAUDE.md, .claude/CLAUDE.md e CLAUDE.local.md dos projetos que eu indicar; as regras em ~/.claude/rules e .claude/rules; a memória automática, em ~/.claude/projects/<projeto>/memory/; os hooks e os servidores MCP configurados, só pelo nome e pelo que fazem. Nunca copie settings.json, settings.local.json, .claude.json nem .mcp.json: eles podem ter chaves.
7. **Perguntas:** faça até 5 perguntas sobre o que ficou em dúvida (para que serve uma skill, se ainda está em uso, que rotina atende, o que precisa melhorar). Espere a minha resposta. Se eu disser "pode gerar", gere com o que tiver.
8. **Cópia limpa:** monte a pasta skills/, com uma subpasta por skill minha, com o mesmo nome, a mesma estrutura e todos os arquivos da original, mas: troque segredos por <<REMOVIDO>> (exemplo: TOKEN = "<<REMOVIDO>>"); troque dados de pessoas por marcadores ([CPF], [TELEFONE], [E-MAIL]); tire planilhas, documentos e bases com dados reais de clientes e cite-os no inventário. No Claude Code, monte também a pasta claude_code/, com os comandos, os agentes, os CLAUDE.md, as regras e as memórias de trabalho, com a mesma limpeza. As cópias mantêm o formato original; as regras de formato abaixo valem para os arquivos que você escrever.
9. **Gere os arquivos** descritos a seguir.

## Arquivos a gerar

No claude.ai, entregue para eu baixar. Com acesso a pastas, pergunte onde está a minha pasta do dossiê (DOSSIE_HTI_..., normalmente na Área de Trabalho) e grave na subpasta 5_SKILLS dela; se eu não souber, grave em _DOSSIE_HTI_SKILLS, dentro da pasta atual. O DOSSIE_SKILLS.zip leva também as pastas skills/ e claude_code/, com a estrutura de pastas. Sem poder criar arquivos, inclua no documento único o texto de cada arquivo das skills, com o separador e o caminho (exemplo: <!-- ARQUIVO: skills/cotacao-frete/SKILL.md -->).

**INVENTARIO_DE_SKILLS.md**, neste modelo:

```markdown
# Inventário de skills: {nome} ({setor})
- Data: AAAA-MM-DD | Onde rodou: claude.ai, Claude Code ou Cowork | Skills anexadas: {quantidade}

## Visão geral
(um parágrafo e a tabela: ID | skill | de onde veio | onde está | rotina atendida | uso | reaproveitamento)

## Fichas das minhas skills
(uma ficha por skill que eu criei, enviei ou adaptei, com IDs S01, S02..., no modelo abaixo; sem skills minhas, escreva "Nada encontrado" e o motivo)

## Skills que eu uso, mas não são minhas
(tabela: skill | origem: colega, HTI, Anthropic ou plugin | para que eu uso | frequência)

## Comandos e agentes do Claude Code
(tabela: nome | tipo: comando ou agente | onde está | o que faz | rotina atendida; só se você rodou no Claude Code)

## Achados de segurança
(tabela: arquivo | linha | tipo | o que foi feito na cópia; nunca o valor; se havia senha ou token escrito, recomende a troca)

## Sugestões para os agentes da HTI
(quais skills dá para aproveitar como estão, quais precisam de ajuste e quais se juntam com outras)

## Pendências e perguntas
```

Modelo da ficha de skill:

```markdown
### {ID} — {nome da skill}
- **De onde veio:** criada por mim, criada com a ajuda do Claude numa conversa, enviada por mim (de onde tirei) ou adaptada de outra skill.
- **Onde está:** Customize › Skills, ~/.claude/skills, pasta .claude/skills de um projeto, ou plugin do Cowork.
- **Descrição:** o texto literal do campo description.
- **O que faz:** uma ou duas frases.
- **Quando é acionada:** os pedidos ou as situações em que o Claude usa a skill.
- **Rotina atendida:** o ID e o nome da rotina (R01, R02...), se souber.
- **Arquivos:** cada arquivo da skill (SKILL.md, scripts, modelos, referências), com uma linha sobre cada um, e o que ficou fora da cópia limpa.
- **Scripts e dependências:** linguagens, bibliotecas, programas e sites usados.
- **Ferramentas e conectores:** e-mail, Drive, planilhas e sistemas que ela lê ou altera.
- **Configuração e segredos:** ONDE ficam e os NOMES. Nunca os valores.
- **Uso:** com que frequência e se ainda está em uso.
- **Funciona bem?** resultados, erros conhecidos e as correções que eu sempre faço.
- **Riscos:** o que pode dar errado se um agente usar a skill sozinho (envia e-mail, grava em sistema, sobrescreve planilha).
- **Reaproveitamento pelo agente:** alto, médio ou baixo, e o que precisaria mudar.
- **Origem:** [CONFIRMADO], [HISTÓRICO] ou [SUPOSIÇÃO].
```

**PERSONALIZACOES.md**: as minhas preferências e instruções pessoais (texto literal, só a parte de trabalho); a memória sobre o meu trabalho; os estilos (nome e instruções); os conectores e para que uso cada um; no Claude Code, o resumo dos CLAUDE.md, das regras, da memória automática, dos hooks e dos servidores MCP.

**skills/** e, no Claude Code, **claude_code/**: as cópias limpas do passo 8.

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
- se forem vários arquivos, crie também um único .zip com todos, chamado DOSSIE_SKILLS.zip;
- no fim, mostre os arquivos para eu baixar (ou diga em que pasta eles estão).

**Opção 2: documento único na conversa.** Se não consegue criar arquivos:
- avise em uma frase e escreva tudo como um único documento Markdown;
- comece cada arquivo com uma linha separadora exatamente assim: `<!-- ARQUIVO: nome_do_arquivo.md -->` (é a única marcação fora do Markdown);
- coloque o documento dentro de um bloco de código aberto e fechado com quatro crases, e não três, para os blocos internos não quebrarem quando eu copiar;
- se ficar longo, divida em partes ("Parte 1 de 3") e pare no fim de cada parte; eu digito "continue" para receber a próxima.
