# Sbarazzino, ora con tutti i giochi di carte

App Android con quarantadue giochi di carte: **Sbarazzino, Briscola, Scopa, Tressette, Marafone (Beccaccino), Petrangola, Machiavelli, Scala 40, Burraco, Rubamazzo, Scopone, Asso piglia tutto, Traversone, Briscola in cinque (chiamata), Bestia, Cirulla, Ramino, Sette e mezzo, Cucù, Asino, Tombola, Mercante in fiera, Dubito, Cinquecento, Terziglio (calabresella), Camicia, Otto americano, Presidente, Uomo nero, Pinnacola, Canasta, Famiglia, Poker (all'italiana), Texas Hold'em, Blackjack, Novantanove, Carta in fronte, Golf** e i solitari **Klondike, Piramide, Spider e FreeCell**. In più ci sono nove giochi da tabellone: **Dama** (italiana), **Scacchi**, **Mulino**, **Backgammon**, **Tutti a casa** (pedine e dado, da due a quattro), il **Gioco dell'oca**, **Palazzinaro Euro** con le capitali d'Europa, dove si comprano le città, si costruisce e si riscuotono gli affitti, e il **Palazzinaro Festa**, con minigiochi e corone da conquistare. Nella sezione **Minigiochi** ci sono dodici giochini col dito da fare da soli, e la **Gara di minigiochi** da due a sei.

Si gioca contro il computer (tre livelli, da due a sei al tavolo secondo il gioco) oppure online con chi ha la stessa app; i posti vuoti li occupa il computer.
Carte, tavolo e ritratti sono disegni originali di questo progetto.

Versione attuale: **5.1.0**.

Le grafiche sono due, **Classica** (quella di partenza) e **Carta intagliata**: si scelgono dalle Impostazioni, nella schermata iniziale. Come è fatta la seconda sta in `NOTE-GRAFICA.md`.

Sempre dalle Impostazioni si scelgono gli **effetti**: automatici, completi o leggeri. In automatico i telefoni lenti passano da soli a quelli leggeri (classe `leggera`, funzione `effetti()`): niente giri in 3D, ombre in volo, filtri e lampeggi. Le animazioni continue cambiano solo trasparenza e posizione, mai ombre o filtri.

Nel menu del tavolo si sceglie il **ritmo di gioco**: calmo, normale o svelto. Vale per tutti i giochi.

## Chat

Chi ha già giocato online insieme può scriversi: al tavolo, a fine partita e dalla schermata iniziale. Se l'altro ha l'app chiusa il messaggio lo aspetta.
Al tavolo c'è anche il tasto `#@!`, per sfogarsi con l'avversario (il computer risponde a tono, coi versi di Dante).

I messaggi passano dagli stessi server pubblici gratuiti delle partite, ma partono già cifrati dal telefono (ECDH P-256 e AES-GCM a 256 bit): lungo la strada nessuno li può leggere.
Restano solo sui telefoni di chi si scrive e si cancellano con **Svuota**.

## Premi e parla

Al tavolo online c'è il tasto col microfono: si tiene premuto e si parla, chi è seduto allo stesso tavolo sente dal vivo; appena si lascia il microfono si chiude (al massimo 30 secondi alla volta).
La voce passa dagli stessi server della chat, cifrata sul telefono con una chiave nuova a ogni pressione, e non viene registrata. Chi silenzia una chat non sente nemmeno la voce.

Per parlare serve l'app installata dalla 2.3.0 in poi, che può chiedere il microfono; con l'app di prima, aggiornata via rete, si può solo ascoltare.

## Messaggi vocali

Nella chat, col riquadro vuoto, il tasto microfono registra un messaggio vocale: si tiene premuto, si lascia per mandarlo, si scorre a sinistra per buttarlo (al massimo un minuto).
Arriva anche a chi ha l'app chiusa, appena la riapre. Viaggia cifrato come i messaggi scritti e resta solo sui telefoni di chi si scrive.
Per registrare serve l'app installata dalla 2.3.0 in poi; chi ha una versione del gioco precedente alla 2.4.0 lo riceve appena si aggiorna.

## Sbarazzino in più di due

In due è il gioco di sempre (motore `SB`, codice `sbarazzino`). In tre ognuno per sé, in quattro a coppie e in sei in due squadre si gioca sul motore comune (`CT`, codice `sbarazzini`), con le stesse regole, le accuse e il re bello; in più di due carte e denari vanno a chi ne ha di più.
Sullo scaffale c'è un gioco solo: `padre(id)` dà il nome comune, `inTanti(id, n)` sceglie il motore.

## Culometro e bravurometro

In tutti i giochi due barre in alto dicono quanto contano la fortuna e le scelte; a fine mano c'è il conto, e toccandole si apre il dettaglio con lo storico.
Tavolo, foglio e fine partita usano la stessa asta (`asta`, `astaRiga`, `astaSegna`; il cartello grande è `cartaMis`). In due o a coppie si leggono i numeri di tutti e due; quando ognuno gioca per sé c'è solo il proprio.
La **bravura** confronta ogni mossa con quella di un giocatore attento, usando solo ciò che chi giocava poteva sapere. Il **culo** è ciò che resta del risultato.
Durante la mano le barre usano solo le carte già viste da chi guarda, così non svelano quelle degli altri.
I conti stanno in `CT.misura`; un gioco nuovo li ha se fornisce `campiona`, `finisci` e `svelta`. I pesi di scala 40, ramino, burraco e machiavelli si ricavano con `strumenti/taratura.js`. Le smazzate di Spider che si riescono sempre a finire si trovano con `strumenti/spider.js`.

## Le monete

Un borsellino solo per tutti i giochi: si parte con 1.000 monete. Prima di giocare si sceglie la posta (niente, 10, 50, 100 o 500).
Chi vince prende la posta di tutti; a coppie, vincendo la si raddoppia. Nei giochi coi gettoni (poker, Texas Hold'em, carta in fronte, blackjack, bestia, sette e mezzo, tombola, mercante in fiera) alla fine la posta torna in proporzione ai gettoni rimasti. Un solitario riuscito dà 20 monete. Chi abbandona perde la posta.
Con meno di 100 monete si può fare una ricarica gratuita al giorno, che le riporta a 500. Dalle Impostazioni le monete si spengono.

Le monete sono finte: non si comprano, non diventano soldi o premi e non si regalano. Anche online ogni telefono fa i conti da solo (funzioni `mon…` in `app.js`).
Un gioco nuovo le ha senza fare niente, se finisce con fase `partita` e `vince`; se usa i gettoni va aggiunto a `MONGETT`.

## Palazzinaro Euro

Il gioco dei terreni (`id: 'palazzi'`, schermate in `FAM.palazzi`), con le caselle dell'edizione in euro del 1999: ventidue capitali, quattro aeroporti, Parlamento europeo e Corte di giustizia. I nomi sono in `NOMI_CASELLE`.
Prezzi, affitti e tasse sono quelli classici: di quell'edizione non si è trovata una tabella. Si parte con 1.500 euro, 200 al Via, 50 per uscire di prigione.
Nome, pedine, disegni e testi delle carte sono nostri. La mappa in mezzo (`EUROPA`) viene da Natural Earth, di pubblico dominio.

## Terre di Ventura

L'avventura a tabellone (`id: 'ventura'`, motore vicino a `MIS.ventura`, schermate in `FAM.ventura`).
Non sta sullo scaffale: si apre dalla pagina di Palazzinaro Euro e dalle partite lasciate a metà.
Trentadue caselle in `CASELLE_TERRE`, sei regioni in `REGIONI`, incontri in `INCONTRI`, imprese in `IMPRESE`. La mappa si disegna una volta per capitolo (`regno`), sopra ci sono figure SVG (`EROI`, `BESTIARIO`, `DRAGO`, `FIGV`).
Online chiede almeno la versione scritta in `MINIMA`.

## Palazzinaro Festa

Una città da girare, pochi giri, oggetti, colpi di scena, e un minigioco per tutti alla fine di ogni giro. Vince chi ha più corone.
Le regole stanno nel motore (`id: 'festa'`): le caselle 0-23 sono il giro lungo, 24-29 la scorciatoia. La mappa la disegna `citta` su una tela, una volta sola per ogni ora del giorno; le strade sono i punti di `GIROLUNGO` e `CORTA`.
I sei minigiochi sono in `FGG`: ognuno gioca sul suo telefono con lo stesso seme, e al tavolo arriva solo il risultato, quando tocca a lui.
Un minigioco nuovo vuole una riga in `GIOCHINI` (massimo, quanto fa il computer), una in `FGN` (nome, spiegazione, gesto) e una funzione in `FGG`.

## Minigiochi

Nella home ognuno dei dodici minigiochi si gioca da solo (`salaMini`), con il record e fino a tre stelle: le soglie sono i tre punteggi medi del computer (`ia`). I record stanno in `sbz-fg` e valgono anche a Palazzinaro Festa.
La **Gara di minigiochi** (`id: 'gara'`) è di tre, cinque o otto prove, l'ultima vale doppio; a pari punti c'è lo spareggio. Contro il computer o online, come Festa.
Sei minigiochi sono di Festa (`GIOCHINI`) e sei solo di qui (`GIOCHINI_GARA`): a Festa non si possono aggiungere senza alzare la sua versione in `MINIMA`, perché online un'app più vecchia non li ha.
Un minigioco nuovo vuole una riga in `GIOCHINI_GARA`, una in `FGN`, il colore in `FGC`, l'icona in `FGI` e una funzione in `FGG`.

## Dama, scacchi, mulino, backgammon e Tutti a casa

Dama, scacchi e mulino hanno in comune `tavoliere(D)` e il giocatore `Albero(E, S, storia)`, che cerca le mosse in avanti: ogni gioco dà solo le sue regole in `E` (`gen`, `fa`, `disfa`, `val`). Qui la fortuna non c'entra (`abile: true`): si mostra solo il bravurometro.
Una partita può finire patta: `vince` vale -1 e la posta torna a tutti.
Backgammon e Tutti a casa sono della famiglia `dadi`. I tavolieri li disegna `TAVOL`: ogni gioco dice il fondo, le caselle da toccare e dove stanno i pezzi. Si tocca il pezzo e poi la casella, oppure si trascina.

## Impara a giocare

Ogni gioco ha la sua guida: una lezione a passi, con le carte disegnate e qualche prova da fare toccando la carta giusta. Si apre dalla pagina del gioco e dal menu del tavolo, anche a partita iniziata, e alla fine fa cominciare una partita.
Le lezioni stanno in `GUIDA`, in `sorgenti/gioco/app.js`: un gioco nuovo deve averne una. Se non si gioca con le carte vuole anche la sua icona, in `ICONE`.

## I menù

Nella schermata iniziale la fila delle categorie resta in alto mentre si scorre (`cateHtml`, `cateVai`, `cateOra`) e la lente apre l'elenco alfabetico di tutti i giochi (`cercaDialog`; gli altri nomi con cui si trovano stanno in `ALTRINOMI`).
**I tuoi giochi** mette insieme i preferiti, scelti con la stella nella pagina del gioco (`preferiti` in `sbz-prefs`), le partite lasciate a metà e i giochi più fatti.
Con una partita a metà la pagina del gioco mostra solo Riprendi e Nuova partita: le scelte per la nuova si aprono toccandola (`S.nuova`).
Il menù durante la partita è uno solo per tutti i giochi (`menuTavolo`), e anche la finestra per giocare online (`onlineApri`).

## La TV come tavolo

Per tutti i giochi che si fanno online (non i solitari). Sulla TV si apre `index.html` dal browser (con GitHub Pages acceso:
`massey8280.github.io/Sbarazzino1`) e compare un codice; chi crea il tavolo tocca **Usa la TV** e lo scrive. Da lì la TV mostra
il tavolo o il tabellone. Nei giochi di presa, della scopa e nel Palazzinaro Euro sul telefono restano solo la mano e i comandi; negli altri
il telefono tiene anche il suo tavolo di sempre (`SCHERMI` in app.js: 1 o 2). I dadi si tirano scuotendo il telefono o col tasto.
La TV riceve la partita con tutte le mani coperte, e scarica la versione pubblicata in `aggiornamenti/`.
Sbarazzino in due con la TV usa il motore dei tavoli nuovi (`sbarazzini`), con le stesse regole.
Per provare i sorgenti: `index.html?prova`.

## Installare l'app

Apri questo link dal telefono, scarica il file e installalo (Android chiede di consentire l'installazione dal browser):

https://github.com/massey8280/Sbarazzino1/raw/main/Sbarazzino.apk

Se hai già Sbarazzino installato si aggiorna sopra, senza perdere niente.

## Aggiornamenti

Dalla versione 1.3.0 il gioco si aggiorna da solo: quando c'è Internet l'app guarda in `aggiornamenti/versione.json`,
scarica la versione nuova, controlla che sia firmata da chi la pubblica e la attiva appena torni alla schermata iniziale.
Se una versione non parte, l'app la scarta e torna a quella di prima.

Nell'app: schermata iniziale, in basso, **Versione** → Aggiornamenti.

## La versione per il Play Store

È un'app a parte, **Carte in tavola** (`it.carteintavola.app`), fatta con lo stesso codice: non tocca `Sbarazzino.apk` né `aggiornamenti/`. La costruisce `strumenti/negozio.sh`, che scrive il pacchetto `.aab`.
In `sorgenti/gioco/app.js` ciò che cambia dipende da `NEGOZIO` (`window.__CIT`): si aggiorna solo dal negozio, online si vedono solo gli amici, prima di giocare con gli altri si accettano le regole, dalla chat si blocca e si segnala (`patti`, `segnalaDialog`), il Palazzinaro ha altri nomi, ordine e colori (`negozioPrepara`), e non c'è la TV: la sua pagina usa la versione di sempre e altri server. Restano fuori i giochi d'azzardo e le monete.
Le parolacce le cambia `strumenti/negozio.js`: se una frase del gioco cambia si ferma e dice quale. I testi e le immagini della scheda stanno in `sorgenti/negozio/scheda`.

## Cosa c'è qui

- `Sbarazzino.apk` — l'app da installare
- `index.html` — la pagina da aprire sulla TV (`.nojekyll` serve a GitHub Pages)
- `aggiornamenti/versione.json` — numero dell'ultima versione pubblicata
- `aggiornamenti/sbarazzino-<numero>.json` — il gioco di quella versione, firmato
- `sorgenti/gioco` — il gioco (codice e stile); `sorgenti/avvio` — avvio e aggiornamenti via rete; `sorgenti/guscio` — la parte Android, in formato apktool
- `strumenti/pubblica.sh` — costruisce e firma APK e aggiornamento, con le chiavi prese da una cartella fuori dal repository

La chiave che firma gli aggiornamenti e quella che firma l'APK **non** stanno in questo repository e non vanno mai caricate qui.
