# PROMPT A — Dossiê mestre do meu trabalho (HTI)

Meus dados (se algum ficar em branco, pergunte antes de gerar os arquivos):
- Nome:
- Setor:
- Função:

{{incluir:contexto.md}}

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
{{incluir:ficha_rotina.md}}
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
{{incluir:ficha_automacao.md}}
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

{{incluir:regras.md}}

{{incluir:autoverificacao.md}}

{{incluir:entrega.md}}
