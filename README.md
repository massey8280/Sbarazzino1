# Sbarazzino, ora con tutti i giochi di carte

App Android con tredici giochi di carte: **Sbarazzino, Briscola, Scopa, Tressette, Marafone (Beccaccino), Petrangola, Machiavelli, Scala 40, Burraco, Rubamazzo, Scopone, Asso piglia tutto, Traversone**.

Si gioca contro il computer (tre livelli, da due a sei al tavolo secondo il gioco) oppure online con chi ha la stessa app; i posti vuoti li occupa il computer.
Carte, tavolo e ritratti sono disegni originali di questo progetto.

Versione attuale: **2.2.0**.

## Chat

Chi ha già giocato online insieme può scriversi: al tavolo, a fine partita e dalla schermata iniziale. Se l'altro ha l'app chiusa il messaggio lo aspetta.
Al tavolo c'è anche il tasto `#@!`, per sfogarsi con l'avversario (il computer risponde a tono, coi versi di Dante).

I messaggi passano dagli stessi server pubblici gratuiti delle partite, ma partono già cifrati dal telefono (ECDH P-256 e AES-GCM a 256 bit): lungo la strada nessuno li può leggere.
Restano solo sui telefoni di chi si scrive e si cancellano con **Svuota**.

## Installare l'app

Apri questo link dal telefono, scarica il file e installalo (Android chiede di consentire l'installazione dal browser):

https://github.com/massey8280/Sbarazzino1/raw/main/Sbarazzino.apk

Se hai già Sbarazzino installato si aggiorna sopra, senza perdere niente.

## Aggiornamenti

Dalla versione 1.3.0 il gioco si aggiorna da solo: quando c'è Internet l'app guarda in `aggiornamenti/versione.json`,
scarica la versione nuova, controlla che sia firmata da chi la pubblica e la attiva appena torni alla schermata iniziale.
Se una versione non parte, l'app la scarta e torna a quella di prima.

Nell'app: schermata iniziale, in basso, **Versione** → Aggiornamenti.

## Cosa c'è qui

- `Sbarazzino.apk` — l'app da installare
- `aggiornamenti/versione.json` — numero dell'ultima versione pubblicata
- `aggiornamenti/sbarazzino-<numero>.json` — il gioco di quella versione, firmato

La chiave che firma gli aggiornamenti e quella che firma l'APK **non** stanno in questo repository e non vanno mai caricate qui.
