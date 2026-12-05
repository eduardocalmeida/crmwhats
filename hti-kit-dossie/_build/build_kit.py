#!/usr/bin/env python3
"""Monta o Kit Dossiê HTI a partir das partes em _build/partes/.

Gera:
  colaborador/PROMPTS/*.md           prompts A, B, C e D (partes comuns idênticas)
  colaborador/PROMPTS/dossie-hti.zip os quatro prompts em forma de skill, pronta para upload
  colaborador/1_ABRA_O_GUIA.html     guia visual com os prompts embutidos
  colaborador/PASTA_MODELO/.../LEIA-ME.txt
  dist/KIT_DOSSIE_HTI_v<versão>.zip  o que vai para os colaboradores

Uso: python3 hti-kit-dossie/_build/build_kit.py
"""
import html
import pathlib
import re
import zipfile

VERSAO = '3'
DATA_TEXTO = 'dezembro de 2026'
DATA_ZIP = (2026, 12, 5, 12, 0, 0)  # data fixa: o zip só muda quando o conteúdo muda

RAIZ = pathlib.Path(__file__).resolve().parent.parent
BUILD = RAIZ / '_build'
PARTES = BUILD / 'partes'
COLAB = RAIZ / 'colaborador'
DIST = RAIZ / 'dist'
NOME_KIT = f'KIT_DOSSIE_HTI_v{VERSAO}'
MODELO = COLAB / 'PASTA_MODELO' / 'DOSSIE_HTI_SETOR_NOME-SOBRENOME_AAAAMMDD'
BAT = COLAB / 'FERRAMENTA_OPCIONAL' / 'EMPACOTAR_DOSSIE.bat'
SKILL_FONTE = BUILD / 'skill' / 'SKILL.md'
SKILL_NOME = 'dossie-hti'
SKILL_ZIP = COLAB / 'PROMPTS' / f'{SKILL_NOME}.zip'

PROMPTS = {
    'A': ('prompt_a.md', 'PROMPT_A_DOSSIE_MESTRE.md', {'NOME_ZIP': 'DOSSIE_MD.zip'}),
    'B': ('prompt_b.md', 'PROMPT_B_PROJETOS_DO_CLAUDE.md', {'NOME_ZIP': 'PROJETO_{nome-do-projeto}.zip'}),
    'C': ('prompt_c.md', 'PROMPT_C_CODIGOS_E_AUTOMACOES.md', {'NOME_ZIP': 'DOSSIE_CODIGOS.zip'}),
    'D': ('prompt_d.md', 'PROMPT_D_SKILLS_E_PERSONALIZACOES.md', {'NOME_ZIP': 'DOSSIE_SKILLS.zip'}),
}

LEIA_ME = {
    'LEIA-ME.txt': """DOSSIÊ HTI — PASTA MODELO

1. Copie esta pasta para a sua Área de Trabalho e renomeie:
   DOSSIE_HTI_SETOR_NOME-SOBRENOME_AAAAMMDD
   Exemplo: DOSSIE_HTI_IMPORTACAO_MARIA-SOUZA_20261210 (sem acentos e sem espaços)
2. Preencha as cinco pastas. Cada uma tem um LEIA-ME.
3. Confira o 3_CHECKLIST_DE_ENVIO.md do kit.
4. Zipe: botão direito na pasta › Compactar para › Arquivo ZIP (Windows 11)
   ou Enviar para › Pasta compactada (Windows 10).

Pode apagar este arquivo.
""",
    '1_DOSSIE_MD/LEIA-ME.txt': """1_DOSSIE_MD — arquivos do Prompt A (dossiê mestre)

Coloque aqui os arquivos .md que o Claude gerou com o Prompt A,
de 00_INDICE.md a 11_PENDENCIAS_E_PERGUNTAS.md, ou o .zip que ele gerou, do jeito que veio.

Se o Claude escreveu tudo na conversa, salve como DOSSIE_COMPLETO.md no Bloco de Notas
(Tipo: Todos os arquivos; Codificação: UTF-8). Se vierem várias partes:
DOSSIE_COMPLETO_parte1.md, DOSSIE_COMPLETO_parte2.md e assim por diante.

Pode apagar este arquivo.
""",
    '2_CODIGOS/LEIA-ME.txt': """2_CODIGOS — seus códigos e automações (Prompt C)

Coloque aqui:
- o INVENTARIO_DE_CODIGOS.md gerado pelo Prompt C;
- a cópia dos códigos, uma subpasta por automação (exemplo: conferencia_invoice);
- as macros do Excel exportadas como .bas (Alt+F11, botão direito no módulo, Exportar arquivo).

Não coloque: senhas, arquivos .env, certificados (.pfx, .p12, .pem, .key),
pastas venv, .venv, __pycache__, .git ou node_modules, planilhas com dados reais, arquivos grandes.

Não tem códigos? Deixe a pasta vazia. Pode apagar este arquivo.
""",
    '3_ANEXOS/LEIA-ME.txt': """3_ANEXOS — modelos e exemplos que ajudam a entender o seu trabalho

Bons anexos: planilhas-modelo (vazias ou com poucas linhas de exemplo), modelos de e-mail,
checklists, manuais internos, prints de telas de sistemas sem dados pessoais,
documentos de exemplo com dados fictícios ou cobertos.

Não coloque: CPF, telefones ou e-mails de pessoas, senhas, certificados, bases inteiras de clientes.
Na dúvida, deixe de fora e cite o arquivo no 11_PENDENCIAS_E_PERGUNTAS.md.

Pode apagar este arquivo.
""",
    '4_PROJETOS_CLAUDE/LEIA-ME.txt': """4_PROJETOS_CLAUDE — um arquivo por Projeto do Claude (Prompt B)

Coloque aqui os arquivos PROJETO_nome.md gerados pelo Prompt B.
Se você tem os arquivos originais que subiu num projeto (modelos, planilhas, manuais),
crie uma subpasta com o nome do projeto e copie para lá.

Não usa Projetos no Claude? Deixe a pasta vazia. Pode apagar este arquivo.
""",
    '5_SKILLS/LEIA-ME.txt': """5_SKILLS — suas skills e personalizações do Claude (Prompt D)

Coloque aqui o DOSSIE_SKILLS.zip que o Claude gerou com o Prompt D, do jeito que veio,
ou os arquivos dele: INVENTARIO_DE_SKILLS.md, PERSONALIZACOES.md e as pastas skills e claude_code.

Não coloque os arquivos originais que você baixou em Customize › Skills: eles podem ter
senhas ou dados de clientes. Vai só a cópia limpa que o Claude entregou.

Não tem skills? Coloque assim mesmo o que o Prompt D gerou: as suas personalizações ajudam.
Pode apagar este arquivo.
""",
}

INCLUIR = re.compile(r'\{\{incluir:([\w.\-]+)\}\}')


def ler(caminho):
    return caminho.read_text(encoding='utf-8')


def montar_prompt(origem, variaveis):
    """Resolve {{incluir:arquivo}} e {{VARIAVEL}}; as partes comuns ficam idênticas nos quatro prompts."""
    texto = ler(PARTES / origem)
    for _ in range(5):
        novo = INCLUIR.sub(lambda m: ler(PARTES / m.group(1)).strip('\n'), texto)
        if novo == texto:
            break
        texto = novo
    for chave, valor in variaveis.items():
        texto = texto.replace('{{%s}}' % chave, valor)
    if '{{' in texto:
        raise SystemExit(f'Marcador sem substituir em {origem}')
    return re.sub(r'\n{3,}', '\n\n', texto).strip('\n') + '\n'


def checar_cercas(nome, texto):
    """Falha se um bloco de código ficou aberto (cercas de 3 ou mais crases)."""
    aberta = None
    for numero, linha in enumerate(texto.splitlines(), 1):
        m = re.match(r'^\s*(`{3,})(.*)$', linha)
        if not m:
            continue
        if aberta is None:
            aberta = (m.group(1), numero)
        elif len(m.group(1)) >= len(aberta[0]) and not m.group(2).strip():
            aberta = None
    if aberta:
        raise SystemExit(f'Bloco de código aberto em {nome}, linha {aberta[1]}')


def escrever_txt_windows(caminho, texto):
    """TXT para o Bloco de Notas: UTF-8 com BOM e quebras de linha CRLF."""
    caminho.parent.mkdir(parents=True, exist_ok=True)
    corpo = texto.replace('\r\n', '\n').replace('\n', '\r\n')
    caminho.write_bytes(b'\xef\xbb\xbf' + corpo.encode('utf-8'))


def normalizar_bat():
    dados = BAT.read_bytes()
    try:
        texto = dados.decode('ascii')
    except UnicodeDecodeError as erro:
        raise SystemExit(f'O .bat deve ser só ASCII (sem acentos): {erro}')
    texto = texto.replace('\r\n', '\n').replace('\n', '\r\n')
    BAT.write_bytes(texto.encode('ascii'))
    return texto.count('\r\n')


def gerar_html(prompts):
    modelo = ler(BUILD / 'guia_template.html')
    trocas = {'VERSAO': VERSAO, 'DATA': DATA_TEXTO}
    for letra, texto in prompts.items():
        trocas[f'PROMPT_{letra}'] = html.escape(texto.rstrip('\n'), quote=False)
        trocas[f'LINHAS_{letra}'] = str(len(texto.splitlines()))
    for chave, valor in trocas.items():
        modelo = modelo.replace('{{%s}}' % chave, valor)
    if '{{' in modelo:
        raise SystemExit('Marcador sem substituir no guia HTML')
    destino = COLAB / '1_ABRA_O_GUIA.html'
    destino.write_text(modelo, encoding='utf-8')
    return destino


def ler_cabecalho_skill(texto):
    """Lê o cabeçalho YAML simples (chave: valor) entre as linhas --- do SKILL.md."""
    m = re.match(r'---\n(.*?)\n---\n', texto, re.S)
    if not m:
        raise SystemExit('SKILL.md sem cabeçalho YAML entre linhas ---')
    campos = {}
    for linha in m.group(1).splitlines():
        chave, sep, valor = linha.partition(':')
        if not sep or not valor.startswith(' '):
            raise SystemExit(f'Linha inválida no cabeçalho do SKILL.md: {linha!r}')
        campos[chave.strip()] = valor.strip()
    return campos


def gerar_skill(prompts):
    """Empacota os prompts como a skill dossie-hti: zip com a pasta da skill na raiz."""
    texto = ler(SKILL_FONTE)
    campos = ler_cabecalho_skill(texto)
    nome, descricao = campos.get('name', ''), campos.get('description', '')
    if nome != SKILL_NOME or not re.fullmatch(r'[a-z0-9]+(-[a-z0-9]+)*', nome) or len(nome) > 64:
        raise SystemExit(f'name inválido no SKILL.md: {nome!r}')
    if not descricao or len(descricao) > 200 or re.search(r'[<>]|: ', descricao):
        raise SystemExit(f'description inválida no SKILL.md ({len(descricao)} caracteres; máximo 200, sem < > nem ": ")')
    referencias = re.findall(r'references/([\w.\-]+\.md)', texto)
    esperados = sorted(destino for _, destino, _ in PROMPTS.values())
    if sorted(set(referencias)) != esperados:
        raise SystemExit(f'O SKILL.md deve citar os prompts {esperados}; cita {sorted(set(referencias))}')
    checar_cercas('SKILL.md', texto)
    arquivos = {'SKILL.md': texto}
    for letra, (_, destino, _) in PROMPTS.items():
        arquivos[f'references/{destino}'] = prompts[letra]
    with zipfile.ZipFile(SKILL_ZIP, 'w', zipfile.ZIP_DEFLATED, compresslevel=9) as z:
        for relativo, conteudo in arquivos.items():
            info = zipfile.ZipInfo(f'{SKILL_NOME}/{relativo}', DATA_ZIP)
            info.compress_type = zipfile.ZIP_DEFLATED
            info.external_attr = 0o644 << 16
            z.writestr(info, conteudo.encode('utf-8'))
    return SKILL_ZIP, len(arquivos), len(descricao)


def gerar_zip():
    DIST.mkdir(exist_ok=True)
    destino = DIST / f'{NOME_KIT}.zip'
    for antigo in DIST.glob('KIT_DOSSIE_HTI_v*.zip'):
        if antigo != destino:
            antigo.unlink()
    arquivos = sorted(p for p in COLAB.rglob('*') if p.is_file())
    with zipfile.ZipFile(destino, 'w', zipfile.ZIP_DEFLATED, compresslevel=9) as z:
        for p in arquivos:
            info = zipfile.ZipInfo(f'{NOME_KIT}/{p.relative_to(COLAB).as_posix()}', DATA_ZIP)
            info.compress_type = zipfile.ZIP_DEFLATED
            info.external_attr = 0o644 << 16
            z.writestr(info, p.read_bytes())
    return destino, len(arquivos)


def main():
    pasta_prompts = COLAB / 'PROMPTS'
    pasta_prompts.mkdir(parents=True, exist_ok=True)
    prompts = {}
    for letra, (origem, destino, variaveis) in PROMPTS.items():
        texto = montar_prompt(origem, variaveis)
        checar_cercas(destino, texto)
        (pasta_prompts / destino).write_text(texto, encoding='utf-8')
        prompts[letra] = texto

    for relativo, texto in LEIA_ME.items():
        escrever_txt_windows(MODELO / relativo, texto)

    linhas_bat = normalizar_bat()
    guia = gerar_html(prompts)
    skill, total_skill, tam_descricao = gerar_skill(prompts)

    for md in sorted(RAIZ.rglob('*.md')):
        checar_cercas(md.relative_to(RAIZ), ler(md))

    pacote, total = gerar_zip()

    print('Prompts:')
    for letra, texto in prompts.items():
        print(f'  {PROMPTS[letra][1]}: {len(texto.splitlines())} linhas, {len(texto.split())} palavras')
    print(f'Guia HTML: {guia.relative_to(RAIZ)} ({guia.stat().st_size // 1024} KB)')
    print(f'Skill: {skill.relative_to(RAIZ)} ({total_skill} arquivos; description com {tam_descricao} caracteres)')
    print(f'Ferramenta .bat: {linhas_bat} linhas, CRLF, ASCII')
    print(f'Zip: {pacote.relative_to(RAIZ)} ({total} arquivos, {pacote.stat().st_size // 1024} KB)')


if __name__ == '__main__':
    main()
