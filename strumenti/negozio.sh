#!/usr/bin/env bash
# Costruisce il pacchetto per il Play Store (.aab), app it.carteintavola.app: è un'app a parte, che non tocca Sbarazzino.apk né aggiornamenti/.
# uso: SERVER=wss://... POSTA=... PRIVACY=https://... REGOLE=https://... strumenti/negozio.sh <cartella chiavi> <codice> <nome> <cartella di uscita>
# Nella cartella chiavi (sempre FUORI dal repository): caricamento.p12 (alias caricamento) e password-caricamento.txt
# NOMI=capitali|romagna|citta|vie: i nomi delle caselle di Palazzinaro. TUTTO=1: anche i giochi d'azzardo e le monete (bollino 18).
# Servono java, node e: AAPT2 e RISORSE (prebuilt/linux/aapt2 e prebuilt/android-framework.jar, dentro apktool 2.12.1), BUNDLETOOL (bundletool-all, da GitHub),
# ANDROID (android-all 16 di Robolectric, da Maven Central)
set -euo pipefail
K=$(cd "$1" && pwd); export V=$2 NOME=$3; mkdir -p "$4"; OUT=$(cd "$4" && pwd); cd "$(dirname "$0")/.."; R=$PWD; N=$R/sorgenti/negozio
case "$K/" in "$R/"*) echo "Le chiavi non devono stare nel repository"; exit 1;; esac
[ -n "${PROVA:-}" ] || for x in SERVER POSTA PRIVACY REGOLE; do [ -n "${!x:-}" ] || { echo "Manca $x"; exit 1; }; done
B=$(mktemp -d); trap 'rm -rf "$B"' EXIT; mkdir -p "$B"/{gen,cls,dex,base/manifest,base/dex}
node strumenti/negozio.js "$B/assets"
"$AAPT2" compile --dir "$N/res" -o "$B/res.zip"
"$AAPT2" link --proto-format -o "$B/base.apk" -I "$RISORSE" --manifest "$N/AndroidManifest.xml" --java "$B/gen" --min-sdk-version 26 --target-sdk-version 36 --compile-sdk-version-code 36 --compile-sdk-version-name 16 --version-code "$V" --version-name "$NOME" -A "$B/assets" --auto-add-overlay "$B/res.zip"
javac -parameters -nowarn --release 11 -Xlint:-options -cp "$ANDROID" -d "$B/cls" $(find "$N/java" "$B/gen" -name '*.java')
java -cp "$BUNDLETOOL" com.android.tools.r8.D8 --release --min-api 26 --output "$B/dex" $(find "$B/cls" -name '*.class')
(cd "$B/base" && unzip -q ../base.apk && mv AndroidManifest.xml manifest/ && cp ../dex/classes.dex dex/ && zip -q -r -9 ../base.zip .)
echo '{"optimizations":{"splitsConfig":{"splitDimension":[{"value":"LANGUAGE","negate":true},{"value":"SCREEN_DENSITY","negate":true},{"value":"ABI","negate":true}]}}}' > "$B/config.json"
A="$OUT/carte-in-tavola-$NOME.aab"; rm -f "$A"
java -jar "$BUNDLETOOL" build-bundle --modules="$B/base.zip" --config="$B/config.json" --output="$A"
jarsigner -keystore "$K/caricamento.p12" -storetype PKCS12 -storepass:file "$K/password-caricamento.txt" -sigalg SHA256withRSA -digestalg SHA-256 "$A" caricamento > "$B/log" || { tail -3 "$B/log"; exit 1; }
java -jar "$BUNDLETOOL" validate --bundle="$A" > /dev/null
java -jar "$BUNDLETOOL" build-apks --bundle="$A" --output="$B/p.apks" --mode=universal --ks="$K/caricamento.p12" --ks-key-alias=caricamento --ks-pass=file:"$K/password-caricamento.txt" --aapt2="$AAPT2" > /dev/null
unzip -o -q "$B/p.apks" universal.apk -d "$B"; cp "$B/universal.apk" "$OUT/prova-$NOME.apk"      # lo stesso contenuto in un APK, per provarlo
ls -la "$A" "$OUT/prova-$NOME.apk"
