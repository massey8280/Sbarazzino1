# Grafica nuova: carta intagliata

Uscita con la 3.7.0, a scelta dalle Impostazioni accanto a quella classica.

## A che punto siamo
- [x] Tappa 2: tavolo di Sbarazzino. Ok di Mattia il 26/12/2026 ("Niente malee").
- [x] Tappa 3: pezzi comuni, home, scheda, tutte le famiglie, fine partita comune.
- [x] Tappa 4: i 41 giochi guardati a 350x640, 390x844, 844x390 e 820x1180 e corretti.
- [x] Le due grafiche si scelgono dalle Impostazioni nella home. Si parte dalla classica. Mattia ha detto "Pubblica" il 26/12/2026.
- [x] Unita la guida "Impara a giocare" (3.6.0 di main) e vestita: stili `.gu*` in fondo a `app.css`.

## Due grafiche, un solo codice
- `CARTA` (da `P.grafica` in `sbz-prefs`) è vera con la carta intagliata. Si decide all'avvio: cambiando scelta la pagina si ricarica.
- Dove le due grafiche differiscono il codice ha `CARTA ? nuova : classica` o `if (CARTA)`. Regole, motori, online e salvataggi sono comuni.
- Ogni novità va guardata in tutte e due. Lo stile classico sta nella prima parte di `app.css`, quello nuovo in fondo sotto `.carta`.
- Le funzioni con due corpi finiscono in `Prima` e `Carta` (`shock`, `shake`, `sweepFx`).

## Dove sta il codice
- `app.js`, sezione "il paese di carta": luce (`LUCE`), tempi (`TM`), paesaggio (`paeCrea`, `paeOra`), risposta al seme (`reagisci`, `schegge`, `posata`), scopa (`spazza`), tocco che salta (`salta`), mossa migliore (`bellaSegna`, `bellaTv`), personaggi (`disegnaPersone`).
- `PAESI`: i sette paesaggi, uno per famiglia (campagna, colline d'autunno, bosco, grano, costa, borgo, lavanda e montagne). `SEGNI`: la costruzione sull'orizzonte. `paeseDi(id)` sceglie; una famiglia nuova vuole una riga in `PAESI`.
- Altri giochi: `tvPae` misura il paesaggio sul loro tavolo, `tvPassato` dice quanta mano è passata, `TVR` li rende più svelti dei tempi scritti accanto a ogni mossa, `finePagina` è la fine partita di tutti.
- Il Bar (La Compagnia) non c'è più: tolto dopo la 4.4.0 su richiesta di Mattia. I suoi dati restano sul telefono in `cit-bar`: non cancellarli e non riusare quella chiave.
- `app.css`, in fondo, "grafica nuova": vale con la classe `carta` su `:root`, messa all'avvio se `CARTA`.
- Di traverso l'ultima mossa (`#tvUltima`) sta a destra, sopra il cartellino del turno, così le carte in tavola hanno tutta l'altezza.

## Regole di stile
- Le carte vincono su tutto: il paesaggio sta sempre sotto, mai filtri di luce sopra le carte.
- Ogni scritta sta su un foglietto bianco con inchiostro `--ink`. Mai testo direttamente sul paesaggio, tranne "Scopa!" e il titolo di fine partita, che hanno il contorno.
- Giallo `--sole` = tocca a te, puoi farlo. Corallo `--corallo` = accusa, sfogo, abbandono. Niente crema o pergamena: il foglio è bianco `--foglio`.
- Carattere dei titoli: Londrina Solid (LC, licenza OFL, ridotto alle lettere italiane). Testi: DM Sans.
- Strati: ombra a due passi più un filo chiaro sul bordo (`foglio()`), sagome morbide (`curva()`), niente sfocature.
- Semi: denari e quadri luce, coppe e cuori acqua, spade e picche vento, bastoni e fiori bosco (`elemento()`).
- Ogni carta vista lascia un segno: girasole, fiume che sale, rondine, albero.
- La luce va dall'alba alla notte con le carte rimaste (o la strada fatta, nei tabelloni). Il cambio è una dissolvenza.
- Si animano solo posizione, rotazione, scala e trasparenza. Un solo effetto forte alla volta. Con movimenti ridotti restano solo gli stati finali.
- Tempi prima del ritmo: mossa 230-290 ms, presa 260, scopa entro 1 s. Tutto passa da `S.fast`.
- Tasti almeno 48 px, tranne i numeri da chiamare in orizzontale (Briscola in cinque), che altrimenti escono dallo schermo.

## Pezzi comuni alle due grafiche (terzo giro, 26/12/2026)
- Tasti: oro il primo (`.btn.gold`), carta chiara tutti gli altri, ruggine o corallo l'accusa. Mai tasti scuri su stoffa scura.
- Pagina di un gioco: sotto "Gioca" la fila `.tassi` (tre `tasso()`: icona, nome, riga piccola). Deve stare tutta in una schermata a 390x844.
- Casa e pagina del gioco (richiesta di Mattia): i giochi di carte mostrano le carte che li rappresentano (`carte` in `SCAFFALE`), gli altri un'icona. Tavoli e tombola in `ICONE` (64x64, colore del riquadro e disegno), minigiochi in `FGI`; le disegna `icona(id)`. Tutte diverse, contorno #17202f, tinte piatte.
- Culo e bravura: `asta`, `astaRiga`, `cartaMis`. Verde e azzurro io, arancio gli altri.

- Menù (27/12/2026): un solo tasto oro per finestra, ed è quello che si usa di più; ciò che cancella è rosso, in fondo, e chiede conferma. Le finestre lunghe sono divise da titoletti; nei moduli in verticale il tasto che conferma resta in vista.

## Quarto giro: più pulita (29/12/2026)
Mattia: "La grafica deve essere abbastanza pulita e non opprimente", senza togliere niente al gioco. Gli stili della classica sono in fondo a `app.css`, "quarto giro", sotto `html:not(.carta)`.
- Un solo sfondo per schermata: il colore della famiglia (`--orlo`, `--orlo2`), e sul tavolo il panno `--cloth`, liscio, con una luce morbida e il medaglione appena visibile. Niente legno, ricami, cuciture, lampada: le immagini `panno` e `legno` non ci sono più in `ART`.
- Il carattere decorato (`--disp`) sta solo nei titoli di pagina, di sezione e di finestra e nei momenti forti (Scopa!, Vince). Nomi, numeri, tasti e stati sono in DM Sans (`--testo`).
- Una sola superficie rialzata alla volta: niente riquadro dentro riquadro. I pannelli secondari sono un velo chiaro (`--velo`), senza ombra.
- Il chiaro pieno e l'oro restano a ciò che si tocca adesso: carte, "Tocca a te", tasto principale.
- In casa tutte le sezioni stanno sullo stesso fondo; la famiglia si riconosce dal titolo e dal suo punto di colore.
- Sulla TV (`html.schermo`) le stesse regole con scritte più grandi: una misura nuova sotto `html:not(.carta)` vince su quelle di `.schermo`, quindi va ripetuta in fondo.
- Carta intagliata: meno creste nel paesaggio, nuvole più leggere, ombre più corte, `#@!` bianco al tavolo.

## Quinto giro: profondità e gerarchia (29/12/2026)
Mattia: "Migliora la grafica", poco dopo il quarto giro. In fondo a `app.css`, "quinto giro".
- Fine partita: una sola pagina, `finePagina`, per tutti i giochi e le due grafiche: ritratti accanto al punteggio, mossa migliore, stessi tasti. Nella classica sopra il titolo ci sono le carte (`fineVent`) se vinci, il ritratto di chi vince (`fineVolto`) se perdi. La mossa migliore ora si segna sempre, non solo con la carta intagliata.
- Casa classica: ogni famiglia apre con il suo colore, che sfuma nel fondo comune. "Gioca ancora" è un velo chiaro, non un blocco oro: l'oro resta alla scelta attiva.
- Tavolo classico: luce al centro, bordi appena più scuri, un filo chiaro. I posti vuoti sono un contorno, non una macchia, in tutte e due.
- Carta intagliata: Londrina solo nei titoli; nomi, numeri e tasti in DM Sans come nella classica. Nella pagina di un gioco titolo e sottotitolo stanno sullo stesso foglio, senza contorno.

## Come si lavora
- `var ART =` (rientrata di due spazi) è una riga da 1,46 milioni di caratteri: non stamparla, sostituirla con un segnaposto e rimetterla con uno script.
- app.js più app.css sotto 3,5 milioni di caratteri. Ora 3,46 con le due grafiche. Il telefono tiene due copie del gioco: meno pesa, meglio è.
- `sbz-bella` e `sbz-bella2` in localStorage sono chiavi nuove, solo per la mossa migliore: i salvataggi non cambiano.

## Non provato
- Telefoni veri, vibrazione, suoni all'orecchio.
