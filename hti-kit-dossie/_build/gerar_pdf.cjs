// Gera colaborador/0_LEIA_PRIMEIRO.pdf a partir de _build/leia_primeiro.html, com o Chromium do Playwright.
// Rode a partir da raiz do repositório: node hti-kit-dossie/_build/gerar_pdf.cjs
// Depois rode o build_kit.py, que coloca o PDF no zip do kit.
const { chromium } = require('playwright');
const fs = require('fs');
const path = require('path');

const BUILD = __dirname;
const RAIZ = path.dirname(BUILD);
const DESTINO = path.join(RAIZ, 'colaborador', '0_LEIA_PRIMEIRO.pdf');

// Versão e data vêm do build_kit.py, para o PDF não ficar com outra versão que o kit.
const script = fs.readFileSync(path.join(BUILD, 'build_kit.py'), 'utf8');
const versao = (script.match(/^VERSAO = '([^']+)'/m) || [])[1];
const data = (script.match(/^DATA_TEXTO = '([^']+)'/m) || [])[1];
if (!versao || !data) throw new Error('VERSAO ou DATA_TEXTO não encontrados no build_kit.py');

const html = fs.readFileSync(path.join(BUILD, 'leia_primeiro.html'), 'utf8')
  .replaceAll('{{VERSAO}}', versao)
  .replaceAll('{{DATA}}', data);
const sobra = html.match(/\{\{[^}]*\}\}/);
if (sobra) throw new Error('Marcador sem valor no leia_primeiro.html: ' + sobra[0]);

(async () => {
  const browser = await chromium.launch();
  try {
    const page = await browser.newPage();
    await page.setContent(html, { waitUntil: 'load' });
    await page.evaluate(() => document.fonts.ready);
    await page.pdf({ path: DESTINO, format: 'A4', printBackground: true, preferCSSPageSize: true });
  } finally {
    await browser.close();
  }
  console.log('PDF: ' + path.relative(process.cwd(), DESTINO));
})().catch(e => { console.error(e); process.exit(1); });
