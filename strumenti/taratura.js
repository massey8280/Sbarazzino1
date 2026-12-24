// Taratura di culo e bravura per scala 40, ramino, burraco e machiavelli, dove le mani finte sono troppo lente.
// Fa giocare fra loro computer di livello diverso e cerca i pesi (minimi quadrati) che spiegano meglio il risultato:
//   stima   = distacco previsto a fine mano, da ciò che vede chi sta per giocare
//   perdita = quanto costa, in punti della mano, ogni errore rispetto al giocatore attento
//   media   = quanto perde a ogni turno un giocatore attento qualsiasi
// uso: node strumenti/taratura.js <gioco> <giocatori> <secondi>
const fs = require('fs'), path = require('path');
const src = fs.readFileSync(path.join(__dirname, '../sorgenti/gioco/app.js'), 'utf8'), da = src.indexOf('var CT_F = '), a = src.indexOf('/* ===== Sbarazzino: interfaccia');
const CT = new Function(src.slice(da, a) + ';return CT;')();
const [id, nn, sec] = [process.argv[2], +process.argv[3], +process.argv[4] || 60], D = CT.giochi[id], Z = CT.MIS[id];
function risolvi(X, Y) {                    // minimi quadrati con un filo di smorzamento
  const k = X[0].length, A = Array.from({ length: k }, () => new Float64Array(k + 1));
  X.forEach((x, r) => { for (let i = 0; i < k; i++) { for (let j = 0; j < k; j++) A[i][j] += x[i] * x[j]; A[i][k] += x[i] * Y[r]; } });
  for (let i = 0; i < k; i++) A[i][i] += 1e-6 * (A[i][i] + 1);
  for (let i = 0; i < k; i++) { let p = i; for (let r = i + 1; r < k; r++) if (Math.abs(A[r][i]) > Math.abs(A[p][i])) p = r; [A[i], A[p]] = [A[p], A[i]]; for (let r = 0; r < k; r++) if (r !== i) { const f = A[r][i] / A[i][i]; for (let c = i; c <= k; c++) A[r][c] -= f * A[i][c]; } }
  return A.map((r, i) => r[k] / r[i]);
}
const media = a => a.reduce((x, y) => x + y, 0) / a.length, dev = a => { const m = media(a); return Math.sqrt(media(a.map(x => (x - m) ** 2))); };
const S = { X: [], Y: [] }, E = { X: [], Y: [] }, pari = [], erra = []; let turni = 0; let mani = 0, errori = 0; const t0 = Date.now();
while (Date.now() - t0 < sec * 1000) {
  const tutti = Math.random() < .5, lv = Array.from({ length: nn }, () => tutti ? 1 : Math.floor(Math.random() * 3)), G = D.nuova({ n: nn, opz: {}, lv: 1, nomi: [] }, Math.random), att = CT.inGioco(G), pe = Array.from({ length: G.ns }, () => null), righe = []; let g = 0, tt = 0; const tot = [];
  try {
    while (G.fase === 'gioco' && g++ < 1500) {
      const p = G.turno, s = G.sq[p], V = D.vista(G, p), a = D.ia(V, p, lv[p], Math.random);
      const e = Z.errori(D, V, p, a); pe[s] = pe[s] ? pe[s].map((x, i) => x + e[i]) : e.slice();
      e.forEach((x, i) => { tot[i] = (tot[i] || 0) + x; }); if (a.t === 'scarta' || id === 'machiavelli') tt++;
      if (!V.pescato && Math.random() < .35) righe.push([s, Z.segni(D, V, p)]);
      D.fai(G, p, a, Math.random);
    }
  } catch (x) { errori++; if (errori < 4) console.log(x.stack.split('\n').slice(0, 3).join(' ')); continue; }
  if (!G.ris) continue; mani++;
  const d = CT.distacchi(CT.esito(G), att), k = Z.errori(D, D.vista(G, 0), 0, null).length; if (tutti) { pari.push(d[0]); erra.push(tot); turni += tt; }
  righe.forEach(([s, x]) => { S.X.push(x); S.Y.push(d[s]); });
  for (let s = 0; s < G.ns; s++) { const x = []; for (let i = 0; i < k; i++) x.push(-CT.distacchi(pe.map(q => q ? q[i] : 0), att)[s]); E.X.push(x); E.Y.push(d[s]); }
}
const f = x => +x.toPrecision(3), r2 = (Q, w) => 1 - media(Q.Y.map((y, i) => (y - Q.X[i].reduce((q, x, j) => q + x * w[j], 0)) ** 2)) / dev(Q.Y) ** 2;
const ws = risolvi(S.X, S.Y), we = risolvi(E.X, E.Y).map(x => Math.max(0, x)), m = erra.reduce((q, x) => q + x.reduce((y, z, i) => y + z * we[i], 0), 0) / turni;
console.log(id, nn, 'mani', mani, 'errori', errori, 'sd', f(dev(pari)), '| stima', JSON.stringify(ws.map(f)), 'R2', f(r2(S, ws)), '| perdita', JSON.stringify(we.map(f)), 'R2', f(r2(E, we)), '| media a turno', f(m));
