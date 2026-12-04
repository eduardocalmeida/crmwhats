---
name: dossie-hti
description: Monta o Dossiê HTI (rotinas, Projetos, códigos e skills do colaborador) para treinar os agentes da HTI. Use quando pedirem o dossiê HTI ou o Prompt A, B, C ou D.
---

# Dossiê HTI

Esta skill traz os quatro prompts do Kit Dossiê HTI, na pasta references. Cada um é um roteiro completo: siga o escolhido como se o colaborador o tivesse colado na conversa.

| Parte | Arquivo | Onde rodar | Pasta do dossiê |
|---|---|---|---|
| A. Dossiê mestre do trabalho | references/PROMPT_A_DOSSIE_MESTRE.md | conversa nova, fora de projetos | 1_DOSSIE_MD |
| B. Um Projeto do Claude | references/PROMPT_B_PROJETOS_DO_CLAUDE.md | conversa nova dentro do projeto | 4_PROJETOS_CLAUDE |
| C. Códigos e automações | references/PROMPT_C_CODIGOS_E_AUTOMACOES.md | Claude Code ou Cowork na pasta dos códigos, ou conversa com os códigos anexados | 2_CODIGOS |
| D. Skills e personalizações | references/PROMPT_D_SKILLS_E_PERSONALIZACOES.md | conversa nova com as skills baixadas anexadas; e no Claude Code | 5_SKILLS |

## Como agir

1. Descubra qual parte o colaborador quer. Se ele não disser, mostre a tabela em poucas linhas e sugira começar pela A.
2. Confira se o lugar é o certo para a parte pedida (a B só funciona dentro de um projeto; a A, fora). Se não for, diga onde rodar e pare.
3. Leia o arquivo da parte inteiro e siga-o à risca: etapas, paradas para perguntas, regras, conferência final e entrega.
4. Pergunte os dados do bloco "Meus dados" (nome, setor e, na parte A, função) antes de começar, se ainda não souber.
5. No fim, diga em que pasta do dossiê salvar o resultado e qual parte vem depois.
