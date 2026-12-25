// Cerca le smazzate di Spider che si riescono a finire: per ognuna trova una soluzione e la rigioca con le regole vere.
// I numeri trovati vanno in SPIDER_BUONE, in sorgenti/gioco/app.js.
// uso: node strumenti/spider.js <semi: 1, 2 o 4> <secondi> [primo numero] [larghezza della ricerca]
const fs = require('fs'), path = require('path');
const src = fs.readFileSync(path.join(__dirname, '../sorgenti/gioco/app.js'), 'utf8'), da = src.indexOf('var CT_F = '), a = src.indexOf('/* ===== Sbarazzino: interfaccia');
const CT = new Function(src.slice(da, a) + ';return CT;')();
const D = CT.giochi.spider, [semi, sec, primo, largo] = [+process.argv[2], +process.argv[3] || 60, +process.argv[4] || 1, +process.argv[5] || 300];
function smazzata(n) {
  const m = D.numero(n);
  const G = D.nuova({ n: 1, opz: { semi, sicura: false } }, Math.random); D.dai(G, m); G.inizio = m; D.azzera(G); return G;
}
const piena = s => s.col.every(x => x.s.length);
function risolvi(G) {
  let fila = [{ col: G.col, f: 0, mz: G.mazzo, v: -1e9, su: null }];
  for (let giro = 0; giro < 6; giro++) {
    const viste = new Set(); let migliori = fila.filter(piena), fermo = 0, top = -1e9;   // si può dare solo se nessuna colonna è vuota
    for (let g = 0; g < 90 && fila.length && fermo < 9; g++) {
      const l = []; for (const s of fila) for (const y of D._figli(G, s, false)) if (!viste.has(y.h)) { viste.add(y.h); if (y.f === 8) return y; l.push(y); }
      l.sort((x, y) => y.v - x.v); fila = l.slice(0, largo); migliori = migliori.concat(l.filter(piena).slice(0, 60)).sort((x, y) => y.v - x.v).slice(0, largo); if (fila.length && fila[0].v > top + .01) { top = fila[0].v; fermo = 0; } else fermo++;
    }
    if (giro === 5) return null; fila = []; for (const s of migliori) for (const y of D._figli(G, s, true)) if (y.a.t === 'pesca') fila.push(y); if (!fila.length) return null;
  } return null;
}
const buone = [], t0 = Date.now(); let n = primo;
for (; Date.now() - t0 < sec * 1000; n++) {
  const G = smazzata(n), s = risolvi(G); if (!s) continue; const via = []; for (let x = s; x.a; x = x.su) via.unshift(x.a);
  for (const m of via) D.fai(G, 0, m, Math.random); if (G.vince !== 0) throw new Error('la soluzione di ' + n + ' non torna'); buone.push(n);
}
console.log(semi, 'semi: provate', n - primo, 'riuscite', buone.length, JSON.stringify(buone));
