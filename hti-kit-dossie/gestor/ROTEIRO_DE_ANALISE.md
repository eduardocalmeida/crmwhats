# Roteiro de análise — do dossiê ao agente

## 1. Receber e conferir (cerca de 5 minutos por dossiê)

1. Registre a entrega na `CONTROLE_DE_ENTREGAS.csv`.
2. Abra o zip e confira:
   - a pasta segue o padrão `DOSSIE_HTI_SETOR_NOME-SOBRENOME_AAAAMMDD`;
   - `1_DOSSIE_MD` tem os arquivos de `00_INDICE.md` a `11_PENDENCIAS_E_PERGUNTAS.md`, ou um `DOSSIE_COMPLETO.md` com separadores `<!-- ARQUIVO: ... -->`;
   - quem tem códigos mandou `2_CODIGOS/INVENTARIO_DE_CODIGOS.md` e, se tem rotinas automáticas, o `2_CODIGOS/ROTINAS_AUTOMATICAS.txt` e os `.bat` que elas executam;
   - `5_SKILLS` tem o `DOSSIE_SKILLS.zip` (ou o `INVENTARIO_DE_SKILLS.md`, o `PERSONALIZACOES.md` e a pasta `skills/`), e as skills marcadas no inventário como do colaborador vieram na pasta;
   - o `00_INDICE.md` diz se o Claude teve acesso às conversas anteriores. Se não teve, o dossiê veio só da entrevista e tende a ser mais raso.
3. Leia duas fichas do `02_ROTINAS.md`. Se estiverem genéricas ("faz o controle dos processos"), devolva com as perguntas do `11_PENDENCIAS_E_PERGUNTAS.md` antes de seguir.
4. Achou senha, token ou certificado? Apague o arquivo, peça a troca da senha e registre na coluna "Problemas encontrados". O mesmo vale para skills baixadas direto do Claude, sem a limpeza do Prompt D: apague e peça a cópia limpa.

## 2. Trazer para análise no Claude Code

Os dossiês não devem entrar no repositório crmwhats. Use um repositório privado só para eles:

1. No GitHub: New repository › nome `hti-dossies` › **Private**.
2. Na página do repositório: Add file › Upload files › arraste os zips para uma pasta `recebidos/` (pelo navegador, até 25 MB por arquivo).
3. Abra uma sessão nova do Claude Code com o repositório `hti-dossies` e cole o prompt da seção 3.

Alternativas: se os zips estiverem numa pasta do Google Drive conectada ao Claude, a análise pode ler de lá; ou rode o Claude Code no seu computador, aberto na pasta onde estão os zips.

## 3. Prompt de análise

```text
Plataforma dos agentes: servidor Linux (Ubuntu) da HTI [e DETALHES DA PLATAFORMA, se já estiverem definidos]. Todo script precisa rodar no Linux. As skills seguem o padrão SKILL.md; se a plataforma for outra, adapte só o empacotamento.

Você vai analisar os dossiês de trabalho dos colaboradores da HTI, empresa de comércio exterior. O objetivo é preparar os agentes de IA que vão assumir o trabalho feito no computador (e-mails, planilhas, sistemas e documentos) e escrever as skills deles.

Material: os arquivos .zip em recebidos/. Cada zip traz uma pasta DOSSIE_HTI_SETOR_NOME-SOBRENOME_AAAAMMDD com:
- 1_DOSSIE_MD: 00_INDICE.md a 11_PENDENCIAS_E_PERGUNTAS.md (Prompt A), ou DOSSIE_COMPLETO*.md com separadores <!-- ARQUIVO: nome.md -->;
- 2_CODIGOS: códigos, INVENTARIO_DE_CODIGOS.md e ROTINAS_AUTOMATICAS.txt, a lista do que roda sozinho no computador: tarefas agendadas (com o XML de cada uma), o que inicia com o Windows, serviços e scripts abertos (Prompt C);
- 3_ANEXOS: modelos e exemplos;
- 4_PROJETOS_CLAUDE: PROJETO_*.md (Prompt B);
- 5_SKILLS: DOSSIE_SKILLS.zip ou INVENTARIO_DE_SKILLS.md, PERSONALIZACOES.md, skills/<nome>/ (cópias limpas das skills) e claude_code/ (Prompt D).
As informações vêm marcadas como [CONFIRMADO], [HISTÓRICO] ou [SUPOSIÇÃO].

Faça, nesta ordem:

1. Preparação. Extraia cada zip em trabalho/<nome-do-zip>/ e coloque trabalho/ no .gitignore. Nomes de arquivo com acento podem vir em CP437 ou CP850: corrija. Divida os DOSSIE_COMPLETO*.md pelos separadores. Extraia também os zips que estiverem dentro dos zips.
2. Conferência, em analise/00_PANORAMA.md. Para cada dossiê: arquivos presentes e ausentes; se o Claude teve acesso às conversas anteriores; número de rotinas e de skills; proporção de itens [CONFIRMADO], [HISTÓRICO] e [SUPOSIÇÃO]; tamanho das pendências; uma nota (A, B ou C) com o motivo.
3. Segurança, em analise/ALERTAS_DE_SEGURANCA.md. Procure senhas, tokens, chaves, certificados (.pfx, .p12, .pem, .key, .env) e dados pessoais (CPF, telefones, e-mails de pessoas), inclusive nas pastas skills/ e claude_code/. Registre só arquivo, linha e tipo, nunca o valor, e não copie esses trechos para nenhum outro arquivo.
4. Mapa de rotinas, em analise/01_MAPA_DE_ROTINAS.md. Todas as rotinas de todos os dossiês, unindo as iguais ou parecidas, citando as origens (exemplo: IMPORTACAO_MARIA-SOUZA/R03) e as skills, comandos e agentes que já atendem cada uma, agrupadas por setor e por etapa do processo: pré-embarque, embarque, desembaraço, pós-desembaraço, financeiro e comercial.
5. Priorização, em analise/02_PRIORIZACAO.md. Tabela: rotina | horas por semana somadas | frequência | risco de erro | facilidade técnica | sistemas | prioridade. Justifique as 10 primeiras.
6. Sistemas, em analise/03_SISTEMAS_E_INTEGRACOES.md. Para cada sistema: quem usa, para quê e como um agente acessaria (API, navegador, arquivo, e-mail, integração existente), com os bloqueios (certificado digital A3, captcha, VPN, horários).
7. Base de conhecimento, em analise/04_BASE_DE_CONHECIMENTO/: um GLOSSARIO.md único; REGRAS_DE_NEGOCIO.md, por cliente e por operação; MODELOS_DE_EMAIL.md; CHECKLISTS.md; PROMPTS_DOS_COLABORADORES.md, com os melhores prompts, o autor e quando usar; INSTRUCOES_DOS_COLABORADORES.md, com as instruções e preferências dos PERSONALIZACOES.md que devem valer para os agentes.
8. Skills existentes, em analise/05_SKILLS_EXISTENTES.md. Todas as skills, comandos e agentes enviados (pastas skills/ e claude_code/ e as fichas dos inventários): o que cada um faz, rotina atendida, qualidade, sobreposições e a decisão: adotar como está, adaptar, juntar com outra ou descartar.
9. Skills dos agentes, em analise/06_SKILLS/<nome-da-skill>/. Uma skill para cada rotina do mapa com informação suficiente, começando pelas 10 priorizadas; quando já existir skill de colaborador para a rotina, parta dela. Formato (o padrão aberto de skills, o mesmo do Claude):
   - pasta com o nome da skill: minúsculas, números e hífens, até 64 caracteres (exemplo: conferencia-invoice);
   - SKILL.md começando pelo cabeçalho YAML entre linhas ---, com name (igual ao nome da pasta) e description (até 200 caracteres, dizendo o que a skill faz e quando usar; sem os sinais < e >);
   - corpo do SKILL.md enxuto: objetivo; quando usar e quando não usar; entradas; passo a passo; regras de decisão; pontos de aprovação humana; saídas; exceções e como tratar;
   - references/ com o que só precisa ser lido quando necessário (regras por cliente, modelos de e-mail, trechos do glossário, checklists), citado no SKILL.md e a um nível de profundidade;
   - scripts/ com código reaproveitado de 2_CODIGOS, sem segredos (credenciais vêm de variáveis de ambiente ou de conectores); assets/ com modelos de arquivo;
   - TESTES.md com 5 casos de teste tirados dos exemplos reais e como medir o sucesso.
   Empacote cada skill em analise/06_SKILLS/_zips/<nome>.zip, com a pasta da skill na raiz do zip e sem o TESTES.md, pronto para Customize › Skills ou Organization settings › Plugins & skills. Liste todas em analise/06_SKILLS/00_INDICE.md: skill | rotina | origem (dossiê e ID) | skill de colaborador usada como base | maturidade (PRONTA PARA PILOTO, RASCUNHO ou FALTA INFORMAÇÃO) | o que falta.
10. Agentes, em analise/07_AGENTES.md: quais agentes (por setor ou por etapa do processo), as skills de cada um, ferramentas e acessos, pontos de aprovação humana e como medir o resultado.
11. Códigos, em analise/08_CODIGOS.md. Para cada automação: o que faz, qualidade, riscos e a recomendação: reaproveitar, adaptar ou reescrever como script de uma skill. Para cada rotina automática (as do ROTINAS_AUTOMATICAS.txt e da seção Rotinas automáticas do inventário), escreva a versão para o servidor Linux: o script em Python, o agendamento (cron ou timer do systemd), as pastas e os acessos de que precisa, e o que não converte por depender do Windows (programa .exe, macro, Outlook, certificado A3), com a alternativa.
12. Perguntas de volta, em analise/09_PERGUNTAS/<colaborador>.md: objetivas e em ordem de importância.

Regras: tudo rastreável à origem (dossiê e ID); não invente; o que faltar vira pergunta. Escreva em português do Brasil. Ao final, resuma em até 15 linhas o que encontrou e proponha 3 skills para o piloto, com o motivo. Faça commit da pasta analise/, nunca da pasta trabalho/.
```

## 4. O que sai da análise

| Arquivo | Conteúdo |
|---|---|
| `analise/00_PANORAMA.md` | Quem enviou, cobertura e qualidade de cada dossiê |
| `analise/ALERTAS_DE_SEGURANCA.md` | Onde apareceram segredos ou dados pessoais, sem os valores |
| `analise/01_MAPA_DE_ROTINAS.md` | Todas as rotinas, unificadas, por setor e por etapa do processo |
| `analise/02_PRIORIZACAO.md` | Ganho, risco e facilidade de cada rotina; as 10 primeiras |
| `analise/03_SISTEMAS_E_INTEGRACOES.md` | Como um agente acessaria cada sistema e o que bloqueia |
| `analise/04_BASE_DE_CONHECIMENTO/` | Glossário, regras de negócio, modelos de e-mail, checklists e prompts |
| `analise/05_SKILLS_EXISTENTES.md` | As skills, comandos e agentes dos colaboradores: adotar, adaptar, juntar ou descartar |
| `analise/06_SKILLS/` | Uma skill por rotina (SKILL.md, referências, scripts e testes), o índice de maturidade e os zips prontos para instalar |
| `analise/07_AGENTES.md` | Quais agentes, as skills de cada um, acessos e pontos de aprovação humana |
| `analise/08_CODIGOS.md` | Reaproveitar, adaptar ou reescrever cada automação |
| `analise/09_PERGUNTAS/` | Perguntas de volta para cada colaborador |

## 5. Validar e começar pequeno

1. Leve o mapa de rotinas e a skill da rotina para quem faz a rotina (cerca de 30 minutos). Corrija o que estiver errado.
2. Responda às perguntas de volta e atualize a base de conhecimento e as skills.
3. Teste a skill numa conta de teste: Customize › Skills › + › Create skill › Upload a skill, com o zip de `analise/06_SKILLS/_zips/`, e rode os 5 casos do `TESTES.md`.
4. Piloto: uma skill, duas semanas, com o agente sempre pedindo aprovação humana antes de enviar e-mail ou gravar em sistema. Meça tempo gasto, erros e retrabalho.
5. Deu certo? Publique a skill para a equipe em Organization settings › Plugins & skills e passe para a próxima da lista.
