# _build — como regenerar o kit

- `partes/`: os textos dos prompts. `prompt_a.md` a `prompt_d.md` são os esqueletos; cada marcador de inclusão (`{{incluir:arquivo.md}}`) puxa uma parte comum (contexto, regras, fichas, conferência e entrega), que assim fica idêntica nos quatro prompts.
- `skill/SKILL.md`: a skill `dossie-hti`, que embrulha os quatro prompts. O script confere o cabeçalho (name em minúsculas com hífens; description com até 200 caracteres) e monta `colaborador/PROMPTS/dossie-hti.zip`, com a pasta da skill na raiz do zip e os prompts em `references/`.
- `leia_primeiro.html` e `gerar_pdf.cjs`: o resumo em PDF, `colaborador/0_LEIA_PRIMEIRO.pdf`. O `gerar_pdf.cjs` põe a versão e a data do `build_kit.py` no HTML e imprime com o Chromium (Node com Playwright). O `build_kit.py` não gera o PDF, só o coloca no zip: depois de mudar o HTML ou a versão, rode `node hti-kit-dossie/_build/gerar_pdf.cjs` e depois o `build_kit.py`.
- `guia_template.html`: a página do guia. O script põe nela os quatro prompts, as contagens de linhas, a versão e a data.
- `build_kit.py`: gera `colaborador/PROMPTS/` (prompts e skill), `colaborador/1_ABRA_O_GUIA.html` e os LEIA-ME da pasta modelo (UTF-8 com BOM e quebras CRLF, para o Bloco de Notas); normaliza o `.bat` (só ASCII, CRLF); monta `dist/KIT_DOSSIE_HTI_v<versão>.zip`. Para com erro se algum bloco de código ficar aberto ou algum marcador sobrar.

Rode a partir da raiz do repositório:

```bash
python3 hti-kit-dossie/_build/build_kit.py
```

Não edite à mão os arquivos gerados (`colaborador/PROMPTS/`, `colaborador/1_ABRA_O_GUIA.html`, `colaborador/0_LEIA_PRIMEIRO.pdf`, os LEIA-ME da pasta modelo e o zip): a próxima execução sobrescreve.
