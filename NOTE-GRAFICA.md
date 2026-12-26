# Grafica nuova: carta intagliata

Ramo `grafica-nuova`. Mai su main: da main l'aggiornamento arriva da solo ai telefoni. Pubblica solo Mattia.

## A che punto siamo
- [x] Tappa 2: tavolo di Sbarazzino completo (distribuzione, presa, scopa, conteggio, fine partita, copertina "in due").
- [ ] Ok di Mattia sul tavolo. Prima di averlo non si va avanti.
- [ ] Tappa 3: pezzi comuni, home, Il Bar che diventa La Compagnia, poi una famiglia di giochi alla volta.
- [ ] Tappa 4: tutti i 41 giochi a 350, 390, 844x390 e tablet.

## Dove sta il codice
- `app.js`, sezione "il paese di carta": colori della luce (`LUCE`), tempi (`TM`), paesaggio (`paeCrea`, `paeOra`), risposta al seme (`reagisci`, `schegge`, `posata`), scopa (`spazza`), tocco che salta (`salta`), mossa migliore (`bellaSegna`), dorso e Dante.
- `app.css`, in fondo, "grafica nuova": vale solo dove `:root` ha la classe `carta`. La mette `render()`, la condizione è in `inCarta()`. Per estendere a un'altra schermata si allarga quella.
- Finita l'estensione si tolgono: classe `carta`, stili vecchi, `tingiPanni`, `sweepFx`, `confetti`, `shock`, immagini legno, panno, bordo, scopa e il carattere SS in ART.

## Regole di stile
- Le carte vincono su tutto: il paesaggio sta sempre sotto, mai filtri di luce sopra le carte.
- Ogni scritta sta su un foglietto bianco con inchiostro `--ink`. Mai testo direttamente sul paesaggio, tranne "Scopa!" e il titolo di fine partita, che hanno il contorno.
- Giallo `--sole` = tocca a te, puoi farlo. Corallo `--corallo` = accusa, sfogo, abbandono. Niente crema o pergamena: il foglio è bianco `--foglio`.
- Carattere dei titoli: Londrina Solid (LC, licenza OFL, ridotto alle lettere italiane). Testi: DM Sans.
- Strati: ombra a due passi più un filo chiaro sul bordo (`foglio()`), sagome morbide (`curva()`), niente sfocature.
- Semi: denari e quadri luce, coppe e cuori acqua, spade e picche vento, bastoni e fiori bosco (`elemento()`).
- Ogni carta vista lascia un segno: girasole, fiume che sale, rondine, albero.
- La luce cambia a ogni distribuzione: alba, giorno, tramonto, notte sull'ultima. Il cambio è una dissolvenza.
- Si animano solo posizione, rotazione, scala e trasparenza. Un solo effetto forte alla volta. Con movimenti ridotti restano solo gli stati finali.
- Tempi prima del ritmo: mossa 230-290 ms, presa 260, scopa entro 1 s. Tutto passa da `S.fast`.
- Tasti almeno 48 px.

## Come si lavora
- `var ART =` (rientrata di due spazi) è una riga da 1,46 milioni di caratteri: non stamparla, sostituirla con un segnaposto e rimetterla con uno script.
- app.js più app.css sotto 3,5 milioni di caratteri. Ora 2,79. Il telefono tiene due copie del gioco: meno pesa, meglio è.
- `sbz-bella` in localStorage è una chiave nuova, solo per la mossa migliore: i salvataggi non cambiano.

## Non provato
- Telefoni veri, vibrazione, suoni all'orecchio, partita online tra due telefoni con la grafica nuova.
