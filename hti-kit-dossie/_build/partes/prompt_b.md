# PROMPT B — Dossiê de um Projeto do Claude (HTI)

Este prompt é usado dentro de um Projeto do Claude, numa conversa nova aberta dentro dele. Um projeto por vez.

Meus dados (se algum ficar em branco, pergunte antes de gerar o arquivo):
- Nome:
- Setor:

{{incluir:contexto.md}}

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
{{incluir:ficha_rotina.md}}
```

{{incluir:regras.md}}

{{incluir:autoverificacao.md}}

{{incluir:entrega.md}}
