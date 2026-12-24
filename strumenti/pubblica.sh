#!/usr/bin/env bash
# Costruisce e firma una versione: Sbarazzino.apk e aggiornamenti/.
# uso: strumenti/pubblica.sh <cartella chiavi> <v> <nome> <codice apk> "<nota>"
# Nella cartella chiavi (sempre FUORI dal repository): machiavelli-release.p12, password.txt, aggiornamenti-privata.pem
# Servono java, node e: APKTOOL=apktool_2.9.3.jar  FIRMA=uber-apk-signer-1.3.0.jar
# PROVA=<cartella> scrive lì invece che nel repository e accetta chiavi qualsiasi.
set -euo pipefail
K=$(cd "$1" && pwd); V=$2; NOME=$3; COD=$4; NOTA=$5; cd "$(dirname "$0")/.."; R=$PWD; OUT=${PROVA:-$R}
CERT=c77e93d4754bffe124552e313c4cec0d2efbb9656ffb35200ec6c6abce652da9      # chi firma l'APK già installato
case "$K/" in "$R/"*) echo "Le chiavi non devono stare nel repository"; exit 1;; esac
B=$(mktemp -d); trap 'rm -rf "$B"' EXIT
cp -r sorgenti/guscio "$B/g"; sed -i "s/versionCode: .*/versionCode: $COD/; s/versionName: .*/versionName: $NOME/" "$B/g/apktool.yml"
{ sed "s/@V@/$V/; s/@NOME@/$NOME/" sorgenti/avvio/testa.js; cat sorgenti/gioco/app.js sorgenti/avvio/coda.js; } > "$B/g/assets/app.js"; cp sorgenti/gioco/app.css "$B/g/assets/"
java -jar "$APKTOOL" b "$B/g" -o "$B/s.apk" >/dev/null
P=$(tr -d '\r\n' < "$K/password.txt")
java -jar "$FIRMA" -a "$B/s.apk" --ks "$K/machiavelli-release.p12" --ksAlias machiavelli --ksPass "$P" --ksKeyPass "$P" -o "$B/f" > "$B/log" 2>&1 || { sed "s/$P/***/g" "$B/log"; exit 1; }
if [ -z "${PROVA:-}" ] && ! grep -qi "$CERT" "$B/log"; then echo "Questa non è la chiave dell'app già installata: mi fermo"; exit 1; fi
mkdir -p "$OUT/aggiornamenti"
V=$V NOME=$NOME NOTA=$NOTA K=$K OUT=$OUT PROVA=${PROVA:-} node <<'JS'
const fs = require('fs'), c = require('crypto'), e = process.env, v = +e.V;
const js = fs.readFileSync('sorgenti/gioco/app.js', 'utf8'), css = fs.readFileSync('sorgenti/gioco/app.css', 'utf8');
const key = c.createPrivateKey(fs.readFileSync(e.K + '/aggiornamenti-privata.pem')), dati = Buffer.from([v, e.NOME, js, css].join('\n'));
const firma = c.sign('sha256', dati, { key, dsaEncoding: 'ieee-p1363' }), pub = /KEY = '([^']+)'/.exec(fs.readFileSync('sorgenti/avvio/testa.js', 'utf8'))[1];
const buona = c.verify('sha256', dati, { key: c.createPublicKey({ key: Buffer.from(pub, 'base64'), format: 'der', type: 'spki' }), dsaEncoding: 'ieee-p1363' }, firma);
if (!buona && !e.PROVA) { console.error("Questa non è la chiave degli aggiornamenti che l'app conosce: mi fermo"); process.exit(1); }
const file = 'sbarazzino-' + v + '.json', d = e.OUT + '/aggiornamenti/';
fs.writeFileSync(d + file, JSON.stringify({ v, nome: e.NOME, js, css, firma: firma.toString('base64') }));
fs.writeFileSync(d + 'versione.json', JSON.stringify({ v, nome: e.NOME, file, shell: 2, note: e.NOTA }, null, 1) + '\n');
JS
cp "$B"/f/*.apk "$OUT/Sbarazzino.apk"; echo "Pronto: $NOME ($V)"
