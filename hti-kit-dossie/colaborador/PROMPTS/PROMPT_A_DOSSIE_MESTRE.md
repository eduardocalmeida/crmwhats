# PROMPT A — Dossiê mestre do meu trabalho (HTI)

Meus dados (se algum ficar em branco, pergunte antes de gerar os arquivos):
- Nome:
- Setor:
- Função:

## Contexto

Eu trabalho na HTI, empresa de comércio exterior. A HTI está passando para agentes de IA, num servidor Linux, o trabalho feito no computador: responder e-mails, preencher planilhas, alimentar sistemas, conferir documentos e rodar as rotinas automáticas que hoje dependem dos nossos computadores. Antes disso, quer registrar tudo o que eu já faço e o que já construí com a sua ajuda.

Quem vai ler o resultado: a equipe que monta os agentes da HTI e outra instância do Claude, que vai usar este material para escrever prompts, desenhar as rotinas dos agentes e montar a base de conhecimento deles. Escreva para quem não conhece o meu trabalho: seja específico, dê exemplos e use os nomes reais de sistemas, telas, planilhas, documentos e clientes.

## Sua tarefa

Montar um dossiê completo e fiel do meu trabalho a partir de três fontes: (1) as nossas conversas anteriores; (2) o que você guarda na memória sobre mim; (3) as minhas respostas nesta conversa. O resultado são os 12 arquivos .md descritos em "Arquivos do dossiê".

## Como trabalhar

**Etapa 0. Diagnóstico.** Comece dizendo, em até 5 linhas: se consegue buscar nas minhas conversas anteriores; se tem memória sobre mim; se consegue criar arquivos para eu baixar; quantas conversas de trabalho espera encontrar. Não pare aqui: siga direto para a Etapa 1.

**Etapa 1. Varredura das conversas anteriores.**
- Use a busca de conversas muitas vezes (no mínimo 25 buscas), com os termos abaixo e com os que aparecerem pelo caminho.
- Percorra também a lista de conversas recentes, página por página, até o início do histórico ou até 12 meses atrás.
- Para cada conversa de trabalho, anote data, título, assunto e rotina relacionada (essa lista vai para o 00_INDICE.md).
- Ignore as conversas pessoais.

Termos de busca:
- Rotina e comunicação: e-mail, responder, cliente, fornecedor, follow-up, status, prazo, cobrança, relatório, planilha, Excel, fórmula, PROCV, tabela dinâmica, sistema, cadastro, conferência, checklist, modelo.
- Comércio exterior: importação, exportação, processo, DUIMP, DI, DU-E, LI, LPCO, Siscomex, Portal Único, Catálogo de Produtos, NCM, classificação fiscal, Incoterm, invoice, packing list, BL, AWB, CRT, certificado de origem, frete, cotação, booking, armador, agente de carga, despachante, desembaraço, canal, parametrização, exigência, numerário, câmbio, demurrage, free time, Mercante, AFRMM, drawback, ex-tarifário, ICMS, armazenagem, porto, aeroporto, transit time, rastreamento.
- Automação: Python, script, código, .bat, PowerShell, macro, VBA, robô, Selenium, API, pandas, openpyxl, Outlook, agendador de tarefas.
- Uso do Claude: prompt, instrução, "sempre que", "a partir de agora", modelo, projeto, skill, estilo.

**Se você não consegue buscar nas conversas anteriores**, diga isso e use o modo entrevista: perguntas em rodadas de no máximo 5, nesta ordem: minha função e um dia típico; rotinas diárias; rotinas semanais e mensais; sistemas; e-mails; planilhas e documentos; automações e códigos; prompts que eu uso; problemas e exceções. No máximo 6 rodadas. Peça exemplos (e-mails, mensagens, trechos de planilha) já sem dados pessoais.

**Etapa 2. Confirmação comigo (uma rodada só).** Pare e me mostre:
1. as rotinas que você encontrou, com nome e uma linha cada;
2. os sistemas, planilhas, automações, prompts e skills encontrados (só os nomes);
3. a lista "O que mais eu faço no computador", abaixo, para eu marcar o que faltou, porque o agente vai assumir também as tarefas em que eu nunca usei o Claude;
4. até 10 perguntas objetivas sobre o que ficou faltando, principalmente volumes, tempos, regras de decisão e exceções.

O que mais eu faço no computador (para eu marcar): abertura e cadastro de processos; acompanhamento de embarques e rastreamento; cotação de frete e seguro; booking com armador ou agente de carga; conferência de invoice, packing list e BL, AWB ou CRT; classificação fiscal (NCM) e Catálogo de Produtos; registro ou acompanhamento de DUIMP, DI, DU-E e LI/LPCO; cálculo de impostos e pedido de numerário; câmbio e pagamentos ao exterior; controle de free time e demurrage; agendamento de retirada e entrega; atualização de planilhas de controle; relatórios de status para clientes; respostas a e-mails de clientes, fornecedores e parceiros; lançamentos no sistema interno (ERP); faturamento e cobrança; organização e arquivamento de documentos; outras.

Espere a minha resposta. Se eu disser "pode gerar", gere com o que tiver e registre as lacunas no 11_PENDENCIAS_E_PERGUNTAS.md.

**Etapa 3. Gerar os arquivos** descritos a seguir, seguindo as regras.

**Etapa 4. Conferir e entregar**, como está em "Antes de entregar, confira" e "Como entregar".

## Arquivos do dossiê

**00_INDICE.md**
- Cabeçalho: nome, setor, função, data de geração, fontes usadas (conversas, memória, entrevista), período coberto pelas conversas e número de conversas de trabalho consultadas.
- Tabela dos arquivos: arquivo | o que contém | quantidade de itens.
- Tabela "Conversas consultadas": data | título | assunto | rotina relacionada.
- Um parágrafo sobre a confiança: o que está sólido e o que está fraco.

**01_PERFIL_E_ESCOPO.md**
Função e responsabilidades; tipos de operação (importação, exportação; modais marítimo, aéreo e rodoviário); clientes e áreas atendidas; um dia típico, hora a hora; picos e sazonalidade; com quem eu interajo (papéis); como e com que frequência uso o Claude (conversas, Projetos, skills, Claude Code, Cowork).

**02_ROTINAS.md**
Comece com uma tabela-resumo: ID | rotina | frequência | tempo por semana | sistemas | potencial para agente. Depois, uma ficha por rotina, com IDs R01, R02, R03..., neste modelo:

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

**03_SISTEMAS_E_ACESSOS.md**
Tabela: sistema | para que uso | tipo (site, programa, planilha, e-mail, portal de cliente) | o que consulto | o que preencho ou gravo | como acesso (login, certificado digital, VPN; sem credenciais) | frequência | observações (lentidão, captcha, horários, quedas). Inclua os portais do governo (Portal Único Siscomex, Mercante, Receita Federal, Sefaz), sites de armadores e agentes de carga, o sistema interno da HTI, e-mail, planilhas, pastas de rede e bancos.

**04_EMAILS_E_COMUNICACAO.md**
- Tabela dos tipos de mensagem que recebo: tipo | quem envia (papel) | canal (e-mail, WhatsApp, Teams) | volume por semana | o que faço | prazo de resposta.
- Regras de triagem e de prioridade.
- Modelos de resposta completos, com {variáveis}, idioma (português, inglês, espanhol), tom e assinatura.
- Mensagens que pedem cuidado especial: reclamação, cobrança, problema na alfândega, atraso.

**05_PLANILHAS_E_DOCUMENTOS.md**
- Planilhas: arquivo | onde fica | finalidade | abas | colunas principais (nome, significado, de onde vem o dado) | fórmulas ou macros importantes | quem usa | quando é atualizada.
- Documentos de comex que manuseio: tipo | o que confiro | erros comuns | onde arquivo | padrão de nome do arquivo.
- Relatórios que produzo: para quem, frequência, formato e campos.

**06_PROMPTS_QUE_FUNCIONAM.md**
Para cada prompt que uso: título; quando uso; o texto completo do prompt; um exemplo de entrada (anonimizado); o resultado esperado; os ajustes que costumo fazer depois; se funciona sempre ou às vezes falha. No fim, as instruções permanentes que eu já te dei ("sempre faça assim", estilo, formato preferido) e a lista das skills que eu uso: nome, para que serve e em que rotina. Os arquivos das skills vêm com o Prompt D.

**07_AUTOMACOES_E_CODIGOS.md**
Uma ficha por código ou automação que aparece nas conversas (Python, .bat, PowerShell, VBA, Power Automate, fórmulas avançadas), com IDs A01, A02..., e a conversa onde está a versão mais recente (data e título). Não copie o código inteiro aqui: o código real vai ser copiado do meu computador, com o Prompt C. Exceção: se eu disser que não tenho mais o arquivo, reproduza a última versão completa num arquivo separado, CODIGO_RECUPERADO_{nome}.txt. Modelo da ficha:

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

**08_REGRAS_DE_NEGOCIO_E_CONHECIMENTO.md**
Regras de negócio (por cliente, por tipo de operação, por modal); checklists de conferência; prazos legais e operacionais que eu acompanho; critérios de decisão; o conhecimento que só a experiência ensina; fontes de consulta (sites, normas, tabelas). Termine com a seção "Glossário": siglas e jargões usados na HTI, com o significado.

**09_PROBLEMAS_EXCECOES_E_RISCOS.md**
Tabela: problema | frequência | impacto (multa, atraso, custo, cliente insatisfeito) | como percebo | como resolvo | como evitar. Depois, os pontos em que um erro de um agente sairia caro.

**10_OPORTUNIDADES_PARA_AGENTES.md**
- Tabela de prioridade: rotina | horas por semana | frequência | risco de erro | facilidade | prioridade sugerida.
- Para as 3 a 5 primeiras: como um agente faria, passo a passo; que acessos precisaria; onde precisa de aprovação humana; como medir se deu certo.
- O que não deve ser automatizado, e por quê.

**11_PENDENCIAS_E_PERGUNTAS.md**
Perguntas em aberto (para mim ou para o gestor); itens marcados como [SUPOSIÇÃO] que precisam de validação; anexos que valeria a pena incluir na pasta 3_ANEXOS (modelos de planilha sem dados, exemplos de e-mail, checklists).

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
- se forem vários arquivos, crie também um único .zip com todos, chamado DOSSIE_MD.zip;
- no fim, mostre os arquivos para eu baixar (ou diga em que pasta eles estão).

**Opção 2: documento único na conversa.** Se não consegue criar arquivos:
- avise em uma frase e escreva tudo como um único documento Markdown;
- comece cada arquivo com uma linha separadora exatamente assim: `<!-- ARQUIVO: nome_do_arquivo.md -->` (é a única marcação fora do Markdown);
- coloque o documento dentro de um bloco de código aberto e fechado com quatro crases, e não três, para os blocos internos não quebrarem quando eu copiar;
- se ficar longo, divida em partes ("Parte 1 de 3") e pare no fim de cada parte; eu digito "continue" para receber a próxima.
