// Editable lines and outlines for pptxgenjs. All coordinates are inches on the slide.
//   const { line, flow, svg } = require('./draw.js')(pres);
module.exports = (pres) => {
  // A line that ends exactly on the border leaves a white hairline there, so it runs on a little.
  const slideW = pres.presLayout.width / 914400, edge = (x) => Math.abs(x) < 0.01 ? -0.03 : Math.abs(x - slideW) < 0.01 ? slideW + 0.03 : x;
  const style = (o) => ({
    objectName: o.name,
    ...(o.fill ? { fill: { color: o.fill } } : {}),
    line: o.width === 0 ? { type: 'none' } : { color: o.color || pres.SchemeColor.accent1, width: o.width || 6, ...(o.dash ? { dashType: o.dash } : {}), ...(o.arrow ? { endArrowType: 'triangle' } : {}) },
  });

  // Freeform with a tight box around it. pts: {x, y, move?, c?: [x1, y1, x2, y2]} or {close: true}
  function freeform(slide, pts, o) {
    const xs = [], ys = [];
    for (const p of pts) if (!p.close) { xs.push(p.x); ys.push(p.y); if (p.c) { xs.push(p.c[0], p.c[2]); ys.push(p.c[1], p.c[3]); } }
    if (xs.some(Number.isNaN) || ys.some(Number.isNaN)) throw new Error(`draw: broken coordinates in "${o.name}"`);
    const x = Math.min(...xs), y = Math.min(...ys);
    // PowerPoint drops a freeform without width or height.
    const w = Math.max(Math.max(...xs) - x, 0.001), h = Math.max(Math.max(...ys) - y, 0.001);
    const points = pts.map((p) => p.close ? { close: true } : {
      x: p.x - x, y: p.y - y, ...(p.move ? { moveTo: true } : {}),
      ...(p.c ? { curve: { type: 'cubic', x1: p.c[0] - x, y1: p.c[1] - y, x2: p.c[2] - x, y2: p.c[3] - y } } : {}),
    });
    slide.addShape(pres.shapes.CUSTOM_GEOMETRY, { x, y, w, h, points, ...style(o) });
  }

  // Straight line from a to b, in any direction.
  function line(slide, [a, y1], [b, y2], o = {}) {
    const x1 = edge(a), x2 = edge(b);
    slide.addShape(pres.shapes.LINE, { x: Math.min(x1, x2), y: Math.min(y1, y2), w: Math.abs(x2 - x1), h: Math.abs(y2 - y1), flipH: x2 < x1, flipV: y2 < y1, ...style(o) });
  }

  // Smooth line through the points. It is level at every point, so it joins the next slide without a kink.
  function flow(slide, points, o = {}) {
    freeform(slide, points.map(([x, y]) => [edge(x), y]).map(([x, y], i, points) => {
      if (!i) return { x, y, move: true };
      const [px, py] = points[i - 1], m = (px + x) / 2;
      return { x, y, c: [m, py, m, y] };
    }), o);
  }

  // Outline from an SVG path with absolute M, L, C, Z. `at` is its top left corner, `scale` the inches per unit.
  function svg(slide, d, { at = [0, 0], scale = 1, ...o } = {}) {
    const bad = d.match(/[a-zA-Z]/g)?.find((c) => !'MLCZ'.includes(c));
    if (bad) throw new Error(`draw: "${bad}" is not supported, use absolute M, L, C, Z`);
    const t = d.match(/[MLCZ]|-?\d*\.?\d+/g), pts = []; let i = 0, cmd;
    const next = () => [at[0] + scale * +t[i++], at[1] + scale * +t[i++]];
    while (i < t.length) {
      if (/[MLCZ]/.test(t[i])) cmd = t[i++];
      if (cmd === 'Z') { pts.push({ close: true }); continue; }
      if (cmd === 'C') { const a = next(), b = next(), [x, y] = next(); pts.push({ x, y, c: [...a, ...b] }); continue; }
      const [x, y] = next(); pts.push({ x, y, ...(cmd === 'M' ? { move: true } : {}) });
      if (cmd === 'M') cmd = 'L';
    }
    freeform(slide, pts, o);
  }

  return { line, flow, svg };
};
