# Kit Dossiê HTI

Kit para que cada colaborador que já usa o Claude peça a ele um dossiê do próprio trabalho (rotinas, sistemas, e-mails, planilhas, prompts, códigos, o que roda sozinho no computador e skills), revise e envie tudo numa pasta zipada. Os dossiês voltam para análise no Claude Code e viram mapa de rotinas, base de conhecimento e as skills dos agentes da HTI.

## Como funciona

```
COLABORADOR                                           GESTOR
1. Prepara a pasta DOSSIE_HTI_SETOR_NOME_DATA          7. Recebe e confere (CONTROLE_DE_ENTREGAS.csv)
2. Prompt A: dossiê mestre, 12 arquivos .md            8. Sobe os zips num repositório privado
3. Prompt B: um arquivo por Projeto do Claude          9. Claude Code analisa e escreve as skills dos
4. Prompt C: códigos e rotinas automáticas                agentes (ROTEIRO_DE_ANALISE.md)
5. Prompt D: todas as skills e personalizações        10. Valida com cada colaborador
6. Revisa, zipa (menos de 20 MB) e envia              11. Piloto de uma skill, com aprovação humana
```

## O que tem aqui

| Caminho | Para quê |
|---|---|
| `dist/KIT_DOSSIE_HTI_v3.zip` | O kit que vai para os colaboradores (o conteúdo de `colaborador/`). |
| `colaborador/0_LEIA_PRIMEIRO.pdf` | Resumo em PDF: o que o colaborador faz e como envia. Pode ir à parte, pelo WhatsApp. Fonte em `_build/leia_primeiro.html`. |
| `colaborador/1_ABRA_O_GUIA.html` | Guia visual com botões de copiar os prompts. Abre no navegador, mesmo offline. |
| `colaborador/2_GUIA_DO_COLABORADOR.md` | O mesmo guia, em texto. |
| `colaborador/3_CHECKLIST_DE_ENVIO.md` | Conferência antes de zipar. |
| `colaborador/PROMPTS/` | Prompts A (dossiê mestre), B (Projetos do Claude), C (códigos) e D (skills e personalizações), em `.md`; e `dossie-hti.zip`, os mesmos quatro prompts em forma de skill, para instalar no Claude. |
| `colaborador/PASTA_MODELO/` | A pasta do dossiê pronta, com as cinco subpastas e um LEIA-ME em cada. |
| `colaborador/FERRAMENTA_OPCIONAL/EMPACOTAR_DOSSIE.bat` | Cria a pasta, copia códigos sem segredos, procura arquivos sensíveis e gera o zip. |
| `gestor/MENSAGEM_PARA_COLABORADORES.md` | E-mail, mensagem curta e lembrete prontos. |
| `gestor/ROTEIRO_DE_ANALISE.md` | Como conferir, trazer para o Claude Code e o prompt de análise. |
| `gestor/CONTROLE_DE_ENTREGAS.csv` | Planilha de controle (abre no Excel). |
| `_build/` | Fontes dos prompts e do guia; `build_kit.py` regenera tudo. |

## Passo a passo do gestor

1. **Libere as opções do Claude**, se a HTI usa plano Team ou Enterprise (tabela abaixo).
2. **Publique a skill do kit (opcional)**: em Organization settings › Plugins & skills › Add › Upload a skill, envie o `colaborador/PROMPTS/dossie-hti.zip`. Ela fica ligada para todos, e cada um só escreve, numa conversa nova, "Use a skill dossie-hti e faça o Prompt A". Os prompts para colar continuam valendo.
3. **Personalize a mensagem**: em `gestor/MENSAGEM_PARA_COLABORADORES.md`, troque `[PRAZO]`, `[LOCAL DE ENTREGA]`, `[RESPONSÁVEL]`, `[QUEM VAI ANALISAR]` e `[LINK DO GUIA]`.
4. **Crie o local de entrega**: uma pasta compartilhada (Google Drive, OneDrive ou SharePoint) em que cada um consiga enviar arquivos, com acesso restrito a quem vai analisar.
5. **Comece com um piloto**: 1 ou 2 pessoas, de preferência alguém que tem códigos. Veja onde travaram, ajuste o kit e só então mande para todos.
6. **Distribua**: a mensagem e o `KIT_DOSSIE_HTI_v3.zip`, pelo WhatsApp ou pelo link da pasta compartilhada (o Gmail bloqueia o zip, porque ele tem um `.bat`), ou o link da página do guia.
7. **Receba e confira** com a `CONTROLE_DE_ENTREGAS.csv` e siga o `ROTEIRO_DE_ANALISE.md`.

## Configurações do Claude

| Opção | Onde | Para quê |
|---|---|---|
| Search and reference chats | Settings › Your Claude (layout anterior: Settings › Memory) | O Claude ler as conversas antigas. Só nos planos pagos. |
| Create and edit files | Settings › Capabilities; para a organização, Organization settings › Capabilities | O Claude entregar os `.md` e o `.zip` prontos. Até 30 MB por arquivo. |
| Skills | Customize › Skills; para a organização, Organization settings › Plugins & skills, aba Policy ("Skills" e "Cloud code execution and file creation") | Cada um baixar as próprias skills para o Prompt D; usar a skill `dossie-hti`. |

- Em Team e Enterprise, o dono da organização controla essas opções, e cada membro ainda precisa ligar a busca em conversas nas próprias configurações.
- No plano gratuito não há busca em conversas: o Prompt A passa a entrevistar o colaborador.
- Conversas feitas dentro de um Projeto só são encontradas de dentro do próprio projeto. Por isso existe o Prompt B.
- A aba Inventory de Organization settings › Plugins & skills mostra quais skills os membros criaram, mas não o conteúdo delas. Por isso o Prompt D pede que cada um baixe e envie as suas.
- Os nomes dos menus mudam com as versões do Claude. Se algo não bater, os artigos em Referências trazem o caminho atualizado.

## Cuidados

- **Transparência e LGPD.** Diga para que serve o material, quem vai ler e onde ele fica guardado. O colaborador revisa tudo antes de enviar, e os prompts mandam deixar de fora conversas pessoais e trocar dados de pessoas por marcadores.
- **Segredos.** Nenhum dossiê deve trazer senha, token, chave ou certificado. Se aparecer, apague o arquivo, peça a troca da senha e registre na planilha de controle.
- **Onde guardar.** Os dossiês não devem entrar no repositório crmwhats. Use um repositório privado separado (por exemplo, `hti-dossies`) ou uma pasta de acesso restrito.
- **Skills pessoais.** Skills criadas numa conta pessoal não passam para a conta da empresa quando a pessoa migra para Team ou Enterprise. Quem vai migrar deve baixar as suas antes (Customize › Skills › … › Download).
- **Claude Code.** O histórico local das sessões é apagado depois de cerca de 30 dias, por padrão. Quem programou com o Claude Code deve rodar o Prompt C logo.
- **Exportação completa (opcional).** Em Settings › Privacy, cada pessoa pode exportar todas as conversas da própria conta, inclusive as pessoais; o link de download vale 24 horas. Em Team e Enterprise, o Primary Owner exporta os dados da organização em Organization settings › Data and privacy. Use só com aviso prévio aos colaboradores.
- **Outras IAs.** Quem também usou ChatGPT, Gemini ou Copilot pode rodar o Prompt A nelas; o guia explica como nomear os arquivos.

## Manutenção do kit

Os quatro prompts são montados a partir de `_build/partes/`: regras, fichas, conferência e formato de entrega são comuns e ficam idênticos nos quatro. O `_build/skill/SKILL.md` é a skill que embrulha os quatro prompts. Para mudar algo, edite a parte, o `_build/guia_template.html` ou os `.md` de `colaborador/`, e rode a partir da raiz do repositório:

```bash
python3 hti-kit-dossie/_build/build_kit.py
```

O script regenera os prompts, a skill `dossie-hti.zip`, o guia HTML, os LEIA-ME da pasta modelo e o zip em `dist/`, e para se algum bloco de código ficar aberto, algum marcador sobrar ou o cabeçalho da skill sair do padrão (name em minúsculas com hífens; description com até 200 caracteres). Ao mudar o conteúdo, aumente `VERSAO` no script. O `0_LEIA_PRIMEIRO.pdf` sai do `_build/leia_primeiro.html`: depois de mudar esse arquivo ou a versão, rode `node hti-kit-dossie/_build/gerar_pdf.cjs` antes do `build_kit.py` (precisa de Node com Playwright e Chromium). Detalhes em `_build/LEIA-ME.md`.

## Referências

- [Busca em conversas e memória](https://support.claude.com/en/articles/11817273-use-claude-s-chat-search-and-memory-to-build-on-previous-context)
- [Criar e editar arquivos com o Claude](https://support.claude.com/en/articles/12111783-create-and-edit-files-with-claude)
- [Exportar os seus dados](https://support.claude.com/en/articles/9450526-export-your-claude-data)
- [Exportar os dados da organização](https://support.claude.com/en/articles/13346720-export-your-organization-s-data)
- [Primeiros passos com o Cowork](https://support.claude.com/en/articles/13345190)
- [Acesso local no Claude Desktop](https://claude.com/docs/third-party/claude-desktop/local-access)
- [Usar skills no Claude](https://support.claude.com/en/articles/12512180-use-skills-in-claude)
- [Criar skills personalizadas](https://support.claude.com/en/articles/12512198-how-to-create-custom-skills)
- [Skills da organização](https://support.claude.com/en/articles/13119606-provision-and-manage-skills-for-your-organization)
- [Skills no Claude Code](https://code.claude.com/docs/en/skills)
