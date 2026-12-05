# Guia do colaborador — Dossiê HTI

A HTI está passando para agentes de IA o trabalho feito no computador: e-mails, planilhas, sistemas e documentos. Você já usa o Claude no seu trabalho e, nesse tempo, ensinou a ele muita coisa sobre como as coisas funcionam aqui. Este kit faz o seu Claude organizar tudo isso num dossiê, para que os agentes aprendam com quem já faz.

**O que você vai fazer:** rodar até quatro prompts, revisar o que o Claude gerar, juntar os seus códigos e as suas skills e enviar tudo numa pasta zipada.
**Tempo:** de 1 a 2 horas no total, a maior parte revisando.
**Prazo e local de envio:** estão na mensagem do seu gestor.

O mesmo conteúdo, com botões de copiar, está no `1_ABRA_O_GUIA.html`. O resumo, em PDF, está no `0_LEIA_PRIMEIRO.pdf`.

---

## O que entra e o que não entra

| Entra | Não entra |
|---|---|
| Rotinas e passo a passo | Senhas, PINs, tokens e chaves |
| Sistemas e portais que você usa | Certificados digitais (`.pfx`, `.p12`) e as senhas deles |
| Modelos de e-mail e mensagens | CPF, telefone e e-mail de pessoas |
| Planilhas-modelo (vazias ou com poucas linhas de exemplo) | Bases inteiras de clientes |
| Prompts que funcionam | Conversas pessoais |
| Códigos, macros e automações | Arquivos `.env` e pastas `venv` |
| Skills, comandos e instruções que você deu ao Claude | Arquivos originais das skills, sem a limpeza |
| Regras de negócio, problemas, exceções e ideias | |

Você revisa tudo antes de enviar.

---

## Antes de começar (5 minutos)

1. **Use o computador**: o site claude.ai ou o app do Claude para computador. No celular é difícil baixar e organizar os arquivos.
2. **Confira duas opções nas Configurações (Settings) do Claude:**
   - **Search and reference chats** (buscar e referenciar conversas): em Settings › Your Claude ou, na versão anterior, Settings › Memory. Deixe ligada: é ela que deixa o Claude ler as suas conversas antigas.
   - **Create and edit files** (criar e editar arquivos): em Settings › Capabilities. Deixe ligada: é ela que deixa o Claude entregar os arquivos `.md` prontos para baixar.

   Os nomes podem mudar um pouco conforme a versão e o idioma. Se uma opção não aparecer (plano gratuito, ou conta da empresa sem liberação do administrador), siga assim mesmo: o Claude avisa e passa a fazer perguntas para você.

---

## Etapa 1 — Preparar a pasta

Crie na Área de Trabalho uma pasta com este nome, sem acentos e sem espaços:

```
DOSSIE_HTI_SETOR_NOME-SOBRENOME_AAAAMMDD
Exemplo: DOSSIE_HTI_IMPORTACAO_MARIA-SOUZA_20261210
```

Dentro dela, cinco pastas:

```
DOSSIE_HTI_IMPORTACAO_MARIA-SOUZA_20261210
├── 1_DOSSIE_MD          arquivos .md do Prompt A
├── 2_CODIGOS            seus códigos e o inventário do Prompt C
├── 3_ANEXOS             modelos e exemplos, sem dados sensíveis
├── 4_PROJETOS_CLAUDE    um arquivo por projeto (Prompt B)
└── 5_SKILLS             skills e personalizações (Prompt D)
```

Atalhos: copie a pasta que vem pronta no kit (`PASTA_MODELO`) e renomeie; ou use a ferramenta opcional `FERRAMENTA_OPCIONAL\EMPACOTAR_DOSSIE.bat`, que cria a pasta, copia os códigos sem senhas nem pastas pesadas, procura arquivos sensíveis e gera o zip.

---

## Etapa 2 — Prompt A: dossiê mestre (todos fazem)

1. No Claude, abra uma **conversa nova, fora de qualquer projeto**.
2. Abra `PROMPTS\PROMPT_A_DOSSIE_MESTRE.md` no Bloco de Notas (ou use o botão Copiar do guia em HTML). Preencha nome, setor e função no começo, copie tudo e cole na conversa.
   Outra forma: anexe o arquivo na conversa e escreva "Siga as instruções do arquivo anexo".
3. O Claude vai procurar nas suas conversas e depois **parar com uma lista de rotinas e perguntas**. Responda com calma: é aqui que entra o que ele não sabe, inclusive as tarefas em que você nunca usou o Claude.
4. Quando ele gerar os arquivos, **leia**. Corrija na própria conversa ("a rotina R03 está errada: o certo é...") e peça para gerar de novo.
5. Baixe os arquivos (ou o `.zip` que ele criar) e coloque em `1_DOSSIE_MD`.

**Se o Claude não conseguir criar arquivos**, ele vai escrever tudo na conversa como um documento único. Copie cada parte com o botão de copiar do bloco, cole no Bloco de Notas e salve como `DOSSIE_COMPLETO.md` (em "Tipo", escolha "Todos os arquivos"; em "Codificação", UTF-8). Se vierem várias partes, salve `DOSSIE_COMPLETO_parte1.md`, `DOSSIE_COMPLETO_parte2.md` e assim por diante. Se a resposta parar no meio, escreva "continue".

---

## Etapa 3 — Prompt B: um por Projeto do Claude (se você usa Projetos)

As conversas de dentro de um projeto só são encontradas de dentro do próprio projeto. Por isso:

1. Abra o projeto e comece uma **conversa nova dentro dele**.
2. Envie o `PROMPTS\PROMPT_B_PROJETOS_DO_CLAUDE.md`, com nome e setor preenchidos.
3. Salve o arquivo gerado (`PROJETO_nome.md`) em `4_PROJETOS_CLAUDE`.
4. Se você tem no computador os arquivos que subiu no projeto (modelos, planilhas, manuais), copie para `4_PROJETOS_CLAUDE\nome-do-projeto\`.

Repita em cada projeto de trabalho usado nos últimos 12 meses. Não usa Projetos? Pule esta etapa.

---

## Etapa 4 — Prompt C: códigos e automações (se você criou códigos)

Para quem fez scripts em Python, arquivos `.bat`, PowerShell, macros ou outras automações.

**Com Claude Code ou Cowork** (app do Claude para computador):
1. Abra o Claude Code ou o Cowork na pasta dos seus códigos.
2. Envie o `PROMPTS\PROMPT_C_CODIGOS_E_AUTOMACOES.md`.
3. Ele cria a pasta `_DOSSIE_HTI` com o `INVENTARIO_DE_CODIGOS.md` e uma cópia limpa dos códigos. Copie o conteúdo de `_DOSSIE_HTI` para `2_CODIGOS`.

**Só com o claude.ai:**
1. Abra uma conversa nova, anexe os arquivos de código e envie o Prompt C. Se o site recusar algum tipo de arquivo, anexe uma cópia renomeada para `.txt` (exemplo: `rodar.bat.txt`).
2. Salve o inventário em `2_CODIGOS` e copie para lá os códigos que ele indicar.

**Rotinas automáticas:** em algum momento, o Claude vai pedir que você rode um comando no PowerShell. Ele lista o que roda sozinho no seu computador (as tarefas do Agendador de Tarefas, o que inicia com o Windows e os scripts abertos no momento), só lê e não muda nada. Rode num horário normal de trabalho, com as suas rotinas funcionando. O resultado fica no arquivo `ROTINAS_AUTOMATICAS.txt`, na Área de Trabalho: entregue ao Claude e coloque em `2_CODIGOS`, junto com todos os `.bat` e os arquivos que eles chamam (`.py`, `.ps1`, `.vbs`), mesmo os que ficam fora da pasta dos códigos.

**Ao copiar códigos, deixe de fora:** `venv`, `.venv`, `__pycache__`, `.git`, `node_modules`, arquivos `.env`, certificados, planilhas com dados reais e arquivos muito grandes. Se algum código tem senha escrita dentro, troque a senha por `<<REMOVIDO>>` na cópia e avise o seu gestor, para que ela seja trocada.

**Macros do Excel:** no Excel, tecle Alt+F11, clique com o botão direito no módulo › Exportar arquivo, e salve os `.bas` em `2_CODIGOS`.

**Quem usa Claude Code:** faça esta etapa logo. O histórico local das conversas do Claude Code é apagado depois de 30 dias, por padrão.

---

## Etapa 5 — Prompt D: skills e personalizações (todos fazem)

Skills são instruções e arquivos que ensinam o Claude a fazer uma tarefa do seu jeito. Se você criou alguma, ela é uma das partes mais valiosas do dossiê: dá para aproveitar quase pronta nos agentes.

1. No Claude, abra **Customize › Skills** (ou o endereço `claude.ai/customize/skills`). Em cada skill que **você criou ou enviou**, clique nela, depois no botão **…** ao lado da chave, e escolha **Download**. As skills da Anthropic, as da HTI e as que colegas compartilharam com você não precisam ser baixadas.
2. Abra uma **conversa nova, fora de qualquer projeto**, anexe os arquivos baixados e envie o `PROMPTS\PROMPT_D_SKILLS_E_PERSONALIZACOES.md`, com nome e setor preenchidos.
3. O Claude lê cada skill, tira senhas e dados pessoais, faz algumas perguntas e entrega o `DOSSIE_SKILLS.zip`, com o inventário, as suas personalizações (instruções, memória, estilos e conectores) e uma cópia limpa de cada skill. Salve em `5_SKILLS`.
4. **Quem usa o Claude Code:** rode o Prompt D também nele. O Claude procura as skills, os comandos, os agentes, os arquivos CLAUDE.md e as memórias guardados no seu computador e grava direto em `5_SKILLS`. Autorize quando ele pedir para ler a pasta `.claude` do seu usuário.

Não tem skills? Rode assim mesmo: o Claude registra as suas instruções e configurações e termina rápido. **Não envie os arquivos originais que você baixou**: eles podem ter senhas ou dados de clientes. Vai só o que o Claude entregou, já limpo.

---

## Etapa 6 — Revisar, zipar e enviar

1. Confira o `3_CHECKLIST_DE_ENVIO.md`.
2. Coloque em `3_ANEXOS` os modelos e exemplos que ajudam a entender o seu trabalho (planilhas-modelo, modelos de e-mail, checklists), sem dados pessoais.
3. Zipe a pasta: botão direito na pasta › **Compactar para › Arquivo ZIP** (Windows 11; em algumas versões, "Compactar para arquivo ZIP") ou **Enviar para › Pasta compactada** (Windows 10). A ferramenta opcional também faz isso.
4. O zip deve ter **menos de 20 MB**. Se passar, tire vídeos e bases grandes ou divida em dois (`..._parte1.zip`, `..._parte2.zip`).
5. Envie para o local indicado pelo seu gestor e avise que enviou. Por e-mail, prefira um link (Google Drive ou OneDrive): o Gmail bloqueia zip com arquivo `.bat` dentro.

---

## Dúvidas frequentes

**Não acho a opção de busca nas conversas.**
No plano gratuito ela não existe; em contas da empresa (Team ou Enterprise), o administrador precisa liberar. Rode o Prompt A assim mesmo: o Claude passa a fazer perguntas.

**O Claude disse que não consegue criar arquivos.**
Ligue "Create and edit files" em Settings › Capabilities e comece uma conversa nova. Ou siga com a opção do documento único (veja a Etapa 2).

**A resposta parou no meio.**
Escreva "continue". Se ele recomeçar do zero, peça "continue a partir do arquivo 05".

**O Claude escreveu algo errado.**
Corrija na conversa e peça para gerar o arquivo de novo. Os itens marcados com [SUPOSIÇÃO] são justamente aqueles de que ele não tem certeza: confira esses primeiro.

**Não sei se tenho skills.**
Abra Customize › Skills (`claude.ai/customize/skills`): as que você criou ou enviou aparecem lá. As da Anthropic e as da HTI não precisam ser baixadas. Rode o Prompt D assim mesmo: ele confere com você.

**Prefiro não copiar prompts.**
Se a HTI instalou a skill `dossie-hti`, ela aparece em Customize › Skills. Numa conversa nova, escreva "Use a skill dossie-hti e faça o Prompt A" (ou B, C, D). No plano individual, você mesmo instala: Customize › Skills › + › Create skill › Upload a skill, com o arquivo `PROMPTS\dossie-hti.zip` do kit.

**Tenho muitos projetos no Claude.**
Rode o Prompt B só nos projetos de trabalho usados nos últimos 12 meses.

**Posso mandar planilhas com dados de clientes?**
Prefira o modelo vazio ou com poucas linhas de exemplo. Nada de dados pessoais. Na dúvida, deixe de fora e cite o arquivo no `11_PENDENCIAS_E_PERGUNTAS.md`.

**Meu código tem senha escrita dentro.**
Não envie a senha. Troque por `<<REMOVIDO>>` na cópia e avise o seu gestor, para a senha ser trocada.

**Também usei ChatGPT, Gemini ou Copilot.**
O Prompt A funciona lá também. Salve o resultado em `1_DOSSIE_MD` com o nome da ferramenta no fim (exemplo: `02_ROTINAS_CHATGPT.md`).

**Posso mandar a exportação completa das minhas conversas?**
Só se o gestor pedir: ela traz todas as conversas, inclusive as pessoais.

**A ferramenta .bat não abre ou o antivírus bloqueou.**
Ela é opcional. Crie a pasta à mão e zipe pelo botão direito.

**Quem vai ler o material?**
A equipe que monta os agentes da HTI e o Claude que ajuda nessa montagem. Você revisa tudo antes de enviar.
