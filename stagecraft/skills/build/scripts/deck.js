// Starting point for a clean deck with pptxgenjs: theme, layouts, notes, and lines that reach the edge.
//   const { pres, C, slide, text, line, flow, svg, save } = require('./deck.js')({ title: 'My talk' });
//   const s = slide('page', 'The title says the message', { notes: 'Spoken text', source: 'Miller, 2024' });
//   save('deck.pptx');
const fs = require('fs');

module.exports = ({ title, colors = {}, fonts = {}, layouts = {} } = {}) => {
  const pptxgen = require('pptxgenjs'), JSZip = require('jszip');
  const font = { head: 'Segoe UI Semibold', body: 'Segoe UI', ...fonts };
  const color = { text: '1D1D1F', background: 'FFFFFF', grey: '5F5F66', faint: 'D2D2D7', lead: '0071E3', broken: 'BC1818', soft: '9CCBFA', tint: 'E8F2FD', ...colors };
  const pres = new pptxgen(); pres.layout = 'LAYOUT_WIDE'; pres.title = title || 'Deck';       // 13.333 x 7.5 inches
  pres.theme = { headFontFace: font.head, bodyFontFace: font.body };
  const S = pres.SchemeColor;
  const C = { text: S.text1, background: S.background1, grey: S.text2, faint: S.background2, lead: S.accent1, broken: S.accent2, soft: S.accent3, tint: S.accent4 };

  const field = (name, type, x, y, w, h, fontSize, o = {}) => ({ placeholder: { options: { name, type, x, y, w, h, fontSize, margin: 0, align: 'left', valign: 'middle', color: C.text, ...o }, text: '' } });
  const TITLE = field('title', 'title', 0.9, 0.8, 11.5, 0.8, 38), LABEL = field('label', 'body', 0.9, 0.42, 9, 0.36, 18, { color: C.lead }), SOURCE = field('source', 'body', 0.9, 6.95, 11.5, 0.28, 12, { color: C.grey });
  const all = {
    opening: [field('title', 'title', 0.9, 1.0, 11.5, 2.4, 66, { valign: 'top' }), field('sub', 'body', 0.95, 3.6, 9, 1.0, 24, { color: C.grey, valign: 'top' })],
    page: [LABEL, TITLE, SOURCE],
    number: [LABEL, field('title', 'title', 0.9, 1.5, 11.5, 2.6, 150), field('sub', 'body', 0.95, 4.3, 9, 0.9, 26, { color: C.grey, valign: 'top' }), SOURCE],
    ...layouts,
  };
  for (const [name, objects] of Object.entries(all)) pres.defineSlideMaster({ title: name, background: { color: C.background }, objects });

  // fill: { label, sub, source, ... } goes into the fields of the layout
  function slide(layout, heading, { notes = '', section, ...fill } = {}) {
    if (!all[layout]) throw new Error(`deck: there is no layout "${layout}"`);
    if (section && !pres.sections?.some((x) => x.title === section)) pres.addSection({ title: section });
    const s = pres.addSlide({ masterName: layout, ...(section ? { sectionTitle: section } : {}) }), names = all[layout].map((f) => f.placeholder?.options.name);
    s.addText(heading, { placeholder: 'title' });
    for (const [k, v] of Object.entries(fill)) { if (!names.includes(k)) throw new Error(`deck: layout "${layout}" has no field "${k}"`); if (v) s.addText(v, { placeholder: k }); }
    if (notes) s.addNotes(notes);
    return s;
  }
  const text = (s, t, x, y, w, h, o = {}) => s.addText(t, { isTextBox: true, x, y, w, h, margin: 0, fontSize: 20, align: 'left', valign: 'middle', color: C.text, objectName: typeof t === 'string' ? t.slice(0, 40) : 'Text', ...o });

  // pptxgenjs can't write theme colors, so they go into the finished file.
  async function save(file) {
    await pres.writeFile({ fileName: file });
    const zip = await JSZip.loadAsync(fs.readFileSync(file));
    const c = { dk1: color.text, lt1: color.background, dk2: color.grey, lt2: color.faint, accent1: color.lead, accent2: color.broken, accent3: color.soft, accent4: color.tint, accent5: color.grey, accent6: color.faint, hlink: color.lead, folHlink: color.grey };
    const scheme = `<a:clrScheme name="Deck">${Object.entries(c).map(([k, v]) => `<a:${k}><a:srgbClr val="${v}"/></a:${k}>`).join('')}</a:clrScheme>`;
    for (const name of Object.keys(zip.files).filter((n) => /^ppt\/theme\/theme\d+\.xml$/.test(n))) {
      const xml = await zip.file(name).async('string'), next = xml.replace(/<a:clrScheme[\s\S]*?<\/a:clrScheme>/, scheme);
      if (!next.includes(scheme)) throw new Error('deck: could not write the theme colors');
      zip.file(name, next);
    }
    fs.writeFileSync(file, await zip.generateAsync({ type: 'nodebuffer', compression: 'DEFLATE' }));
    return file;
  }

  return { pres, C, slide, text, save, ...require('./draw.js')(pres) };
};
