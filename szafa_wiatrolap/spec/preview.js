// Schemat poglądowy szafy w wiatrołapie -> PNG (resvg). Użycie: node preview.js <out.png>
const fs = require('fs');
// Wymaga: npm i @resvg/resvg-js@2.6.2 (w katalogu tymczasowym, poza repo; uruchom z NODE_PATH=<tmp>/node_modules)
const { Resvg } = require('@resvg/resvg-js');

const S = 3.2;               // px na cm
const W = 167, D = 101, H = 275;
const SZ = 60;               // głębokość szafy z frontami (propozycja)
const COK = 8;               // cokół (propozycja)
const BL = 3;                // blendy 3 cm: boczne i górna
const KW = W - 2 * BL;       // szerokość korpusu (161)
const col = KW / 3;
let o = [];
const r = (x, y, w, h, a = '') => o.push(`<rect x="${x}" y="${y}" width="${w}" height="${h}" ${a}/>`);
const l = (x1, y1, x2, y2, a = '') => o.push(`<line x1="${x1}" y1="${y1}" x2="${x2}" y2="${y2}" ${a}/>`);
const t = (x, y, s, a = '') => o.push(`<text x="${x}" y="${y}" ${a}>${s}</text>`);
const STK = 'stroke="#333" stroke-width="2"';
const DIM = 'stroke="#444" stroke-width="1.5" marker-start="url(#a)" marker-end="url(#a)"';
const hdim = (x1, x2, y, s) => { l(x1, y, x2, y, DIM); t((x1 + x2) / 2, y - 8, s, 'class="d"'); };
const vdim = (x, y1, y2, s, side = -1) => { l(x, y1, x, y2, DIM); t(x + side * 10, (y1 + y2) / 2 + 6, s, `class="d" text-anchor="${side < 0 ? 'end' : 'start'}"`); };

// ---------- WIDOK Z PRZODU ----------
const fx = 140, fy0 = 1060;                    // lewy dolny róg wnęki
const X = c => fx + c * S, Y = c => fy0 - c * S;
const XF = c => X(BL + c);                    // współrzędne mebla (od lewej krawędzi korpusu)
t(fx - 60, 60, 'Widok z przodu (cm)', 'class="h"');
// ściany wnęki (otoczenie)
r(X(-8), Y(H + 6), 8 * S, (H + 6) * S, 'class="wall"');
r(X(W), Y(H + 6), 8 * S, (H + 6) * S, 'class="wall"');
r(X(-8), Y(H + 6), (W + 16) * S, 6 * S, 'class="wall"');
r(X(-8), Y(0), (W + 16) * S, 4 * S, 'class="floor"');
t(X(W / 2), Y(H + 6) - 8, 'sufit — nie produkt', 'class="n" text-anchor="middle"');
// cokół
r(XF(0), Y(COK), KW * S, COK * S, 'fill="#cfcac2" ' + STK);
for (let i = 0; i < 12; i++) r(XF(4 + i * 13), Y(COK - 2.5), 7 * S, 3 * S, 'fill="#666"');
const front = (x, y, w, h, fill = '#e9e3da') => {
  const g = 0.3;
  r(XF(x + g), Y(y + h - g), (w - 2 * g) * S, (h - 2 * g) * S, `fill="${fill}" ${STK}`);
  const f = h < 50 ? 4.5 : 7;     // ramka frezu: szuflady 4–5, drzwi 6–8
  r(XF(x + f), Y(y + h - f), (w - 2 * f) * S, (h - 2 * f) * S, 'fill="none" stroke="#9a9184" stroke-width="1.5"');
};
for (let c = 0; c < 3; c++) {
  const x = c * col;
  front(x, COK, col, 21); front(x, COK + 21, col, 21);
  [COK + 21, COK + 42].forEach(top => r(XF(x + col / 2 - 12), Y(top - 2.5), 24 * S, 0.9 * S, 'fill="#b08d3c" stroke="#7a5f20"'));
  front(x, 50, col, 155);
  front(x, 205, col, H - BL - 205);
}
// uchwyty drzwi: pionowe, 4 cm od krawędzi otwierania (lewe drzwi — zawias z lewej, uchwyt z prawej)
[0, 1, 2].forEach(c => [100, 210].forEach(z => { const x = c === 0 ? (c + 1) * col - 4 : c * col + 4; r(XF(x) - 2, Y(z + 16), 4, 16 * S, 'fill="#8a6d1f"'); }));
// lustro
r(XF(col + (col - 33) / 2), Y(190), 33 * S, 128 * S, 'fill="#cfe3ee" stroke="#5a8aa5" stroke-width="2"');
l(XF(col + 16), Y(150), XF(col + 26), Y(165), 'stroke="#fff" stroke-width="3"');
l(XF(col + 12), Y(130), XF(col + 28), Y(155), 'stroke="#fff" stroke-width="3"');
t(XF(col * 1.5), Y(118), 'lustro', 'class="n" text-anchor="middle"');
t(XF(col * 1.5), Y(112), '33 × 128', 'class="n" text-anchor="middle"');
// zawiasy (propozycja) – znaczniki
const hinge = (x, y) => r(XF(x) - 3, Y(y) - 9, 6, 18, 'fill="#c0392b"');
[[0, 70], [0, 127], [0, 185], [0, 220], [0, 260]].forEach(([_, y]) => hinge(0.8, y));
[1, 2].forEach(c => [[70], [127], [185], [220], [260]].forEach(([y]) => hinge((c + 1) * col - 0.8, y)));
t(XF(col * 0.5), Y(128), 'drzwi', 'class="l" text-anchor="middle"');
t(XF(col * 2.5), Y(128), 'drzwi', 'class="l" text-anchor="middle"');
t(XF(col * 1.5), Y(240), 'drzwi górne', 'class="n" text-anchor="middle"');
t(XF(col * 0.5), Y(240), 'drzwi górne', 'class="n" text-anchor="middle"');
t(XF(col * 2.5), Y(240), 'drzwi górne', 'class="n" text-anchor="middle"');
for (let c = 0; c < 3; c++) { t(XF(col * (c + .5)), Y(COK + 9), 'szuflada', 'class="n" text-anchor="middle"'); t(XF(col * (c + .5)), Y(COK + 30), 'szuflada', 'class="n" text-anchor="middle"'); }
// wymiary
hdim(XF(0), XF(col), Y(0) + 45, '≈53,7'); hdim(XF(col), XF(2 * col), Y(0) + 45, '≈53,7'); hdim(XF(2 * col), XF(KW), Y(0) + 45, '≈53,7');
hdim(X(0), X(W), Y(0) + 95, '167 (cała wnęka)');
vdim(X(-8) - 18, Y(0), Y(COK), '8', -1);
vdim(X(-8) - 18, Y(COK), Y(50), '42', -1);
vdim(X(-8) - 18, Y(50), Y(205), '155', -1);
vdim(X(-8) - 18, Y(205), Y(H - BL), '67', -1);
// blendy 3 cm (boczne od podłogi do sufitu, górna)
r(X(0), Y(H), BL * S, H * S, 'fill="#ddd6cb" ' + STK);
r(X(W - BL), Y(H), BL * S, H * S, 'fill="#ddd6cb" ' + STK);
r(X(BL), Y(H), KW * S, BL * S, 'fill="#ddd6cb" ' + STK);
vdim(X(W + 8) + 110, Y(0), Y(H), '275', 1);
vdim(X(W + 8) + 25, Y(62), Y(190), '', 1);
t(X(W + 8) + 35, Y(62) + 5, '62', 'class="n"'); t(X(W + 8) + 35, Y(190) + 5, '190', 'class="n"');
t(X(W + 8) + 35, Y(130), 'lustro', 'class="n"');
// legenda
const ly = Y(0) + 140;
r(fx - 60, ly, 14, 22, 'fill="#c0392b"'); t(fx - 38, ly + 17, 'zawiasy: lewe drzwi z lewej, środkowe i prawe z prawej, ciche domykanie', 'class="n"');
r(fx - 60, ly + 34, 28, 6, 'fill="#b08d3c"'); t(fx - 22, ly + 43, 'uchwyty: drzwi — normalne pionowe (ustalone); szuflady — listwa mosiężna (propozycja)', 'class="n"');
r(fx - 60, ly + 58, 28, 18, 'fill="none" stroke="#9a9184" stroke-width="1.5"'); t(fx - 22, ly + 73, 'frez-ramka 3–5 mm: drzwi ok. 6–8 cm, szuflady 4–5 cm od krawędzi', 'class="n"');
r(fx - 60, ly + 84, 28, 8, 'fill="#ddd6cb" ' + STK); t(fx - 22, ly + 93, 'blendy 3 cm: przy obu ścianach (od podłogi do sufitu) i pod sufitem', 'class="n"');
t(fx - 60, ly + 122, 'Wentylacja: szczeliny tylko w cokole. Bez oświetlenia LED.', 'class="n"');
t(fx - 60, ly + 144, 'Fronty: MDF lakierowany mat, kolor jak ściany (Flügger Dawn 01).', 'class="n"');

// ---------- PRZEKRÓJ BOCZNY (sekcja lewa/środkowa) ----------
const sx = 1060, sy0 = 1060;
const SX = d => sx + d * S, SY = Y;   // d = odległość od tylnej ściany wnęki
t(sx - 40, 60, 'Przekrój — część wieszakowa (cm)', 'class="h"');
r(SX(-8), SY(H + 6), 8 * S, (H + 6) * S, 'class="wall"');
r(SX(-8), SY(H + 6), (D + 20) * S, 6 * S, 'class="wall"');
r(SX(-8), SY(0), (D + 20) * S, 4 * S, 'class="floor"');
t(SX(-8) - 6, SY(140), 'ściana tylna', 'class="n" text-anchor="end"');
const k0 = 0, F = SZ;                  // szafa wsunięta do tylnej ściany; F = lico frontów
// pusta przestrzeń
r(SX(F), SY(H), (D - F) * S, H * S, 'fill="url(#hatch)" stroke="#aaa" stroke-dasharray="6 5"');
t(SX((F + D) / 2), SY(150), 'wolna część', 'class="n" text-anchor="middle"');
t(SX((F + D) / 2), SY(143), 'wnęki', 'class="n" text-anchor="middle"');
t(SX((F + D) / 2), SY(133), '≈41', 'class="l" text-anchor="middle"');
// korpus
r(SX(k0), SY(H - BL), (SZ - 2) * S, (H - BL) * S, 'fill="#f6f2ec" ' + STK);
r(SX(k0), SY(H), 0.6 * S, H * S, 'fill="#8a7a66"');      // tył HDF
// wieniec / półki
const shelf = y => r(SX(k0), SY(y + 1.8), (SZ - 2) * S, 1.8 * S, 'fill="#c9b79c" stroke="#6b5a44"');
[COK, 50, 180, 205, 240].forEach(shelf); shelf(H - BL - 1.8);
r(SX(k0), SY(0) - COK * S, (SZ - 4) * S, COK * S, 'fill="#cfcac2" ' + STK);
// szuflady
[[COK + 1.8, 19], [COK + 21, 19]].forEach(([y, h]) => r(SX(k0 + 4), SY(y + h - 2), (SZ - 8) * S, (h - 4) * S, 'fill="#e8dcc8" stroke="#8a7a66"'));
t(SX(k0 + SZ / 2), SY(COK + 9), 'buty', 'class="n" text-anchor="middle"');
t(SX(k0 + SZ / 2), SY(COK + 28), 'buty', 'class="n" text-anchor="middle"');
// drążek + ubrania
o.push(`<circle cx="${SX(k0 + (SZ - 2) / 2)}" cy="${SY(165)}" r="${1.5 * S}" fill="#888" stroke="#333"/>`);
r(SX(k0 + 5), SY(165), (SZ - 12) * S, 110 * S, 'fill="#dfe9f2" fill-opacity="0.6" stroke="#6b8fb0" stroke-dasharray="8 5"');
t(SX(k0 + SZ / 2), SY(115), 'ubrania', 'class="n" text-anchor="middle"');
t(SX(k0 + SZ / 2), SY(108), 'do 110', 'class="n" text-anchor="middle"');
t(SX(k0 + SZ / 2), SY(101), '(dół ≈55)', 'class="n" text-anchor="middle"');
// fronty
r(SX(F - 2), SY(H - BL - 0.3), 2 * S, (H - BL - COK - 0.6) * S, 'fill="#e9e3da" ' + STK);
r(SX(F - 2), SY(H), 2 * S, BL * S, 'fill="#ddd6cb" ' + STK);   // blenda górna
[50, 205].forEach(y => l(SX(F - 2), SY(y), SX(F), SY(y), 'stroke="#fff" stroke-width="2"'));
t(SX(F) + 8, SY(14), 'front', 'class="n"');
// wymiary
const rx = SX(D) + 60;
[[0, COK, '8'], [COK, 50, ''], [50, 165, '165 drążek'], [165, 180, '180'], [180, 205, '205'], [205, 240, '240'], [240, H - BL, '272'], [H - BL, H, '275']].forEach(([a, b]) => l(rx - 6, SY(b), rx + 6, SY(b), 'stroke="#444"'));
l(rx, SY(0), rx, SY(H), 'stroke="#444" stroke-width="1.5"');
[[COK, '8'], [50, '50'], [165, '165 — drążek'], [180, '180 — półka'], [205, '205 — półka / podział modułów'], [240, '240 — półka'], [H - BL, '272 — góra korpusu (+ blenda 3 = 275)']].forEach(([y, s]) => t(rx + 12, SY(y) + 5, s, 'class="n"'));
hdim(SX(0), SX(F), SY(H) - 45, '60 (z frontem)');
hdim(SX(F), SX(D), SY(H) - 45, '≈41');
hdim(SX(0), SX(D), SY(0) + 45, '101 (głębokość wnęki)');
t(SX(D) + 14, SY(0) + 30, 'pokój →', 'class="n"');

// ---------- WIDOK Z GÓRY ----------
const px = 140, py0 = 1510;           // lewy górny róg wnęki (tył)
const PX = c => px + c * S, PY = d => py0 + d * S; // d od tyłu
t(px - 60, 1390, 'Widok z góry (cm)', 'class="h"');
r(PX(-8), PY(-8), (W + 16) * S, 8 * S, 'class="wall"');
r(PX(-8), PY(0), 8 * S, D * S, 'class="wall"');
r(PX(W), PY(0), 8 * S, D * S, 'class="wall"');
r(PX(0), PY(F), W * S, (D - F) * S, 'fill="url(#hatch)" stroke="#aaa" stroke-dasharray="6 5"');
t(PX(W / 2), PY(F + 10), 'wolna część wnęki ≈41', 'class="n" text-anchor="middle"');
const PXF = c => PX(BL + c);
r(PXF(0), PY(k0), 2 * col * S, (SZ - 2) * S, 'fill="#f6f2ec" ' + STK);   // korpus wieszakowy (sekcje lewa + środkowa)
r(PXF(2 * col), PY(k0), col * S, (SZ - 2) * S, 'fill="#f6f2ec" ' + STK);
l(PXF(col), PY(k0), PXF(col), PY(SZ - 2), 'stroke="#999" stroke-dasharray="5 5"');   // przegroda tylko przy szufladach
for (let c = 0; c < 3; c++) r(PXF(c * col + .3), PY(F - 2), (col - .6) * S, 2 * S, 'fill="#e9e3da" ' + STK);
r(PX(0), PY(F - 2), BL * S, 2 * S, 'fill="#ddd6cb" ' + STK); r(PX(W - BL), PY(F - 2), BL * S, 2 * S, 'fill="#ddd6cb" ' + STK);   // blendy
t(PXF(col), PY(k0 + 24), 'wspólny drążek ≈104', 'class="n" text-anchor="middle"');
t(PXF(col * 2.5), PY(k0 + 30), 'półki', 'class="n" text-anchor="middle"');
l(PXF(3), PY(k0 + 29), PXF(2 * col - 3), PY(k0 + 29), 'stroke="#888" stroke-width="3"');
// łuki otwarcia drzwi (propozycja)
const arc = (hx, dir) => { const R = col * S, cx = PX(hx), cy = PY(F); const ex = cx + dir * R; o.push(`<path d="M ${ex} ${cy} A ${R} ${R} 0 0 ${dir > 0 ? 1 : 0} ${cx} ${cy + R}" fill="none" stroke="#c0392b" stroke-dasharray="6 5" stroke-width="1.5"/>`); l(cx, cy, cx, cy + R, 'stroke="#c0392b" stroke-width="2"'); };
arc(BL, 1); arc(BL + 2 * col, -1); arc(W - BL, -1);
t(PX(W) + 40, PY(D + 10), 'łuki otwarcia drzwi', 'class="n"');
t(PX(W) + 40, PY(D + 10) + 22, '(ciche domykanie)', 'class="n"');
hdim(PX(0), PX(W), PY(-8) - 20, '167');
vdim(PX(-8) - 18, PY(0), PY(D), '101', -1);
vdim(PX(W + 8) + 25, PY(0), PY(F), '60', 1);
vdim(PX(W + 8) + 25, PY(F), PY(D), '≈41', 1);
t(PX(W / 2), PY(D + 30), 'pokój / wiatrołap ↓', 'class="n" text-anchor="middle"');

// ---------- PRAWA SEKCJA (szkic wnętrza) ----------
const qx = 1180, qy0 = 2100;
const QY = c => qy0 - c * 2.4, QX = c => qx + c * 2.4;
t(qx - 120, 1390, 'Wnętrze prawej sekcji (cm)', 'class="h"');
r(QX(0), QY(H - BL), col * 2.4, (H - BL) * 2.4, 'fill="#f6f2ec" ' + STK);
r(QX(0), QY(COK), col * 2.4, COK * 2.4, 'fill="#cfcac2"');
[[COK, 21], [COK + 21, 21]].forEach(([y, h]) => r(QX(2), QY(y + h - 1), (col - 4) * 2.4, (h - 2) * 2.4, 'fill="#e8dcc8" stroke="#8a7a66"'));
r(QX(col - 3.6), QY(103.2), 1.8 * 2.4, 53.2 * 2.4, 'fill="#c9b79c" stroke="#6b5a44"');   // listwa dystansowa (strona zawiasów)
[[50, 26.6], [76.6, 26.6]].forEach(([y, h]) => r(QX(2), QY(y + h - 1), (col - 7) * 2.4, (h - 2) * 2.4, 'fill="#e8dcc8" stroke="#8a7a66"'));
t(QX(col / 2 - 1), QY(61), 'wewnętrzna', 'class="n" text-anchor="middle"');
t(QX(col / 2 - 1), QY(88), 'wewnętrzna', 'class="n" text-anchor="middle"');
t(QX(col / 2), QY(COK + 8), 'szuflada', 'class="n" text-anchor="middle"');
t(QX(col / 2), QY(COK + 29), 'szuflada', 'class="n" text-anchor="middle"');
t(QX(-4), QY(COK + 21), 'organizery: czapki, rękawiczki', 'class="n" text-anchor="end"');
[50, 105, 130, 155, 180, 205, 240].forEach(y => { r(QX(0), QY(y + 1.8), col * 2.4, 1.8 * 2.4, 'fill="#c9b79c" stroke="#6b5a44"'); t(QX(col) + 10, QY(y) + 5, String(y), 'class="n"'); });
t(QX(col) + 70, QY(130), 'półki co ≈25 cm', 'class="n"');
t(QX(col) + 70, QY(78), '2 szuflady wewnętrzne', 'class="n"');
t(QX(col) + 70, QY(78) + 22, 'za drzwiami (50–105),', 'class="n"');
t(QX(col) + 70, QY(78) + 44, 'listwa dystansowa przy zawiasach', 'class="n"');

const svg = `<svg xmlns="http://www.w3.org/2000/svg" width="1900" height="2150" viewBox="0 0 1900 2150">
<defs>
<marker id="a" viewBox="0 0 10 10" refX="5" refY="5" markerWidth="8" markerHeight="8" orient="auto"><path d="M0 0 L10 5 L0 10" fill="none" stroke="#444" stroke-width="1.5"/></marker>
<pattern id="hatch" width="12" height="12" patternUnits="userSpaceOnUse" patternTransform="rotate(45)"><line x1="0" y1="0" x2="0" y2="12" stroke="#ddd" stroke-width="3"/></pattern>
<pattern id="wallp" width="10" height="10" patternUnits="userSpaceOnUse" patternTransform="rotate(45)"><rect width="10" height="10" fill="#e4e4e4"/><line x1="0" y1="0" x2="0" y2="10" stroke="#b5b5b5" stroke-width="2"/></pattern>
<style>
text{font-family:'DejaVu Sans',sans-serif;fill:#222}
.h{font-size:34px;font-weight:bold}
.d{font-size:20px;text-anchor:middle;font-weight:bold}
.n{font-size:17px}
.l{font-size:22px;font-weight:bold}
.wall{fill:url(#wallp);stroke:#999}
.floor{fill:#d9c7a7;stroke:#a89270}
</style></defs>
<rect width="100%" height="100%" fill="#fff"/>
${o.join('\n')}
</svg>`;
const png = new Resvg(svg, { font: { loadSystemFonts: true, defaultFontFamily: 'DejaVu Sans' } }).render().asPng();
fs.writeFileSync(process.argv[2], png);
fs.writeFileSync(process.argv[2].replace(/\.png$/, '.svg'), svg);
