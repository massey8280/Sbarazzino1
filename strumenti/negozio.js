// I file del gioco per la versione del Play Store: node strumenti/negozio.js <cartella di uscita>
// Dalle variabili d'ambiente (vedi negozio.sh): V, NOME, SERVER, POSTA, PRIVACY, REGOLE, NOMI, TUTTO
const fs = require('fs'), path = require('path'), e = process.env, R = path.join(__dirname, '..'), O = process.argv[2];
const L = f => fs.readFileSync(path.join(R, f), 'utf8');
if (!O || !(+e.V > 0) || !e.NOME) throw new Error('servono la cartella di uscita, V e NOME');

/* Nel negozio niente parolacce: il culometro si chiama fortunometro. Ogni frase deve esserci: se il gioco cambia, la prova si ferma qui. */
const PAROLE = [
  ['Culometro', 'Fortunometro'], ['Apri il culometro', 'Apri il fortunometro'], ["'Culo sfacciato'", "'Fortuna sfacciata'"], ["'Gran culo'", "'Gran fortuna'"],
  ["'Sfiga nera'", "'Sfortuna nera'"], ["'Sfiga cosmica'", "'Sfortuna cosmica'"],
  ["'trifoglio', 'Culo'", "'trifoglio', 'Fortuna'"], ["ic('trifoglio', 15) + 'Culo'", "ic('trifoglio', 15) + 'Fortuna'"], ["'. Culo: '", "'. Fortuna: '"], ["'di cui culo'", "'di cui fortuna'"],
  ['<b>Culo mano per mano</b>', '<b>Fortuna mano per mano</b>'], ['Il fattore culo', 'Il fattore fortuna'], ['Il culo di uno', 'La fortuna di uno'], ['<span>Culo</span>', '<span>Fortuna</span>'], ['<b>Culo</b>:', '<b>Fortuna</b>:'],
  ['finiscono nel tuo culo', 'finiscono nella tua fortuna'], ['Hai rotto il cazzo!', 'Hai rotto le scatole!'], ['hai rotto il cazzo"', 'hai rotto le scatole"'], ['Che culo!', 'Che fortuna!'], ["'Ed elli avea del cul fatto trombetta', ", '']
];
let js = L('sorgenti/gioco/app.js');
for (const [a, b] of PAROLE) { if (!js.includes(a)) throw new Error('frase non trovata: ' + a); js = js.split(a).join(b); }

const CIT = { v: +e.V, nome: e.NOME, nomi: e.NOMI || 'capitali', posta: e.POSTA || '', privacy: e.PRIVACY || '', regole: e.REGOLE || '' };
if (!e.TUTTO) { CIT.senza = ['poker', 'texas', 'blackjack', 'settemezzo', 'bestia', 'fronte']; CIT.monete = false; }      /* senza azzardo; con TUTTO=1 restano tutti, ma il bollino è da 18 */
const server = (e.SERVER || '').split(',').filter(Boolean);
if (!server.length || server.some(s => !/^wss:\/\/[a-z0-9.-]+(:\d+)?(\/\S*)?$/.test(s))) throw new Error('SERVER: uno o più indirizzi wss://, separati da virgole');
fs.mkdirSync(path.join(O, 'fonts'), { recursive: true });
fs.writeFileSync(path.join(O, 'app.js'), 'window.__CIT=' + JSON.stringify(CIT) + ';window.__SBZ_BROKERS=' + JSON.stringify(server) + ';\n' + js);
fs.copyFileSync(path.join(R, 'sorgenti/gioco/app.css'), path.join(O, 'app.css'));
let h = L('sorgenti/guscio/assets/index.html'); const a = "connect-src 'self' https: wss:";
if (!h.includes(a)) throw new Error('index.html: connect-src cambiato');
h = h.replace(a, 'connect-src ' + server.map(s => /^wss:\/\/[^/]+/.exec(s)[0]).join(' ')).replace(/<title>.*?<\/title>/, '<title>Carte in tavola</title>');
fs.writeFileSync(path.join(O, 'index.html'), h);
for (const f of ['favicon.svg', 'fonts/DMSans_400Regular.woff', 'fonts/DMSans_700Bold.woff']) fs.copyFileSync(path.join(R, 'sorgenti/guscio/assets', f), path.join(O, f));
fs.copyFileSync(path.join(R, 'sorgenti/negozio/licenze.txt'), path.join(O, 'licenze.txt'));
fs.copyFileSync(path.join(R, 'sorgenti/guscio/assets/lucide-react-LICENSE.txt'), path.join(O, 'licenza-icone.txt'));
console.log('negozio', e.NOME, 'giochi tolti:', (CIT.senza || []).join(' ') || 'nessuno', '| server', server.join(' '));
