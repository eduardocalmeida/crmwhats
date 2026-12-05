# PROMPT B — Dossiê de um Projeto do Claude (HTI)

Este prompt é usado dentro de um Projeto do Claude, numa conversa nova aberta dentro dele. Um projeto por vez.

Meus dados (se algum ficar em branco, pergunte antes de gerar o arquivo):
- Nome:
- Setor:

## Contexto

Eu trabalho na HTI, empresa de comércio exterior. A HTI está passando para agentes de IA, num servidor Linux, o trabalho feito no computador: responder e-mails, preencher planilhas, alimentar sistemas, conferir documentos e rodar as rotinas automáticas que hoje dependem dos nossos computadores. Antes disso, quer registrar tudo o que eu já faço e o que já construí com a sua ajuda.

Quem vai ler o resultado: a equipe que monta os agentes da HTI e outra instância do Claude, que vai usar este material para escrever prompts, desenhar as rotinas dos agentes e montar a base de conhecimento deles. Escreva para quem não conhece o meu trabalho: seja específico, dê exemplos e use os nomes reais de sistemas, telas, planilhas, documentos e clientes.

## Sua tarefa

Documentar este Projeto do Claude: as instruções, os arquivos de conhecimento e o que foi feito nas conversas dele. O resultado é um arquivo só, PROJETO_{nome-do-projeto}.md, sem acentos nem espaços no nome.

## Como trabalhar

1. **Diagnóstico** (até 5 linhas): nome do projeto; se você vê as instruções do projeto; quantos arquivos de conhecimento ele tem; se consegue buscar as conversas deste projeto; se consegue criar arquivos para eu baixar. Não pare aqui.
2. **Instruções:** transcreva as instruções do projeto literalmente, inteiras, sem resumir. Se houver senha ou dado pessoal nelas, troque por marcador e me avise.
3. **Arquivos de conhecimento:** monte a tabela arquivo | tipo | conteúdo em 1 ou 2 linhas | ainda é atual? | tem dado sensível? Arquivos curtos que sejam modelos (de e-mail, checklist, tabela de referência) vão transcritos por inteiro no fim, na seção Anexos.
4. **Conversas:** busque nas conversas deste projeto (várias buscas, com termos variados) e extraia rotinas, prompts, decisões e problemas.
5. **Confirmação:** faça até 5 perguntas sobre o que ficou em dúvida e espere a minha resposta. Se eu disser "pode gerar", gere com o que tiver.
6. **Gere o arquivo** no modelo abaixo.

## Modelo do arquivo PROJETO_{nome-do-projeto}.md

```markdown
# Projeto do Claude: {nome do projeto}
- Colaborador: {nome} | Setor: {setor} | Data: AAAA-MM-DD
- Conversas consultadas: {quantidade}, de AAAA-MM-DD a AAAA-MM-DD

## Para que serve este projeto

## Instruções do projeto (texto literal)

## Arquivos de conhecimento

## Rotinas atendidas
(uma ficha por rotina, no modelo abaixo, com IDs formados pela sigla do projeto: IMP-R01, IMP-R02...)

## Prompts usados neste projeto (texto completo)

## Resultados e qualidade
(o que funciona bem, onde o Claude erra, correções que eu faço sempre)

## Sugestões para o agente da HTI
(o que deste projeto deve virar instrução ou base de conhecimento do agente)

## Pendências e perguntas

## Anexos
(modelos curtos transcritos por inteiro)
```

Modelo da ficha de rotina:

```markdown
### {ID} — {nome curto da rotina}
- **Objetivo:** para que serve, em uma frase.
- **Gatilho:** o que faz a rotina começar (e-mail de cliente, chegada de documento, data fixa, mudança de status num sistema).
- **Frequência e volume:** por exemplo, diária, cerca de 15 processos por dia; picos (fim de mês, chegada de navio).
- **Tempo gasto:** por execução e por semana (estimativa).
- **Entradas:** documentos, e-mails, planilhas e sistemas consultados.
- **Passo a passo:**
  1. {passo, com o sistema, a tela ou o arquivo usado}
  2. {próximo passo}
- **Regras de decisão:** "se X, então Y"; prazos, tolerâncias, prioridades, exceções por cliente.
- **Saídas:** o que é produzido ou atualizado (e-mail, planilha, registro em sistema, documento).
- **Quem participa:** papéis internos e externos, sem nomes de pessoas.
- **Problemas comuns:** o que costuma dar errado e como se resolve.
- **Como o Claude ajuda hoje:** o que ele faz nesta rotina e quais prompts e skills eu uso (o texto completo dos prompts vai na parte de prompts).
- **Automação existente:** script, macro ou planilha automatizada (detalhes na parte de automações), ou "nenhuma".
- **Potencial para agente:** alto, médio ou baixo, e por quê; o que deve continuar com aprovação humana.
- **Exemplo real (anonimizado):** um caso concreto, do começo ao fim.
- **Origem:** [CONFIRMADO], [HISTÓRICO] ou [SUPOSIÇÃO].
```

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
- se forem vários arquivos, crie também um único .zip com todos, chamado PROJETO_{nome-do-projeto}.zip;
- no fim, mostre os arquivos para eu baixar (ou diga em que pasta eles estão).

**Opção 2: documento único na conversa.** Se não consegue criar arquivos:
- avise em uma frase e escreva tudo como um único documento Markdown;
- comece cada arquivo com uma linha separadora exatamente assim: `<!-- ARQUIVO: nome_do_arquivo.md -->` (é a única marcação fora do Markdown);
- coloque o documento dentro de um bloco de código aberto e fechado com quatro crases, e não três, para os blocos internos não quebrarem quando eu copiar;
- se ficar longo, divida em partes ("Parte 1 de 3") e pare no fim de cada parte; eu digito "continue" para receber a próxima.
