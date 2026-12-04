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
