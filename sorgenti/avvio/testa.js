/* Sbarazzino — avvio e aggiornamenti via rete.
   Questo pezzo sta solo nell'APK. Sceglie quale versione del gioco far partire (quella dentro l'app o una più
   nuova arrivata dalla rete), controlla se ce n'è una nuova, la scarica, ne verifica la firma e la mette da parte.
   Se una versione arrivata dalla rete non parte, la scarta e torna a quella di prima. */
(function () {
  'use strict';
  var BUILT = { v: @V@, nome: '@NOME@', shell: 3 };
  var BASE = 'https://raw.githubusercontent.com/massey8280/Sbarazzino1/main/aggiornamenti/', APK = 'https://github.com/massey8280/Sbarazzino1/raw/main/Sbarazzino.apk', KEY = 'MFkwEwYHKoZIzj0CAQYIKoZIzj0DAQcDQgAEX/9Kw3Do9tMNhSv9crxGCe0msXu+k3qJlHqEbVyNEo8Gj7kq/61YZPx55kmojkmiUj1D2ny4ENVVLNBI1TWWqg==';
  function get(k) { try { return JSON.parse(localStorage.getItem(k)); } catch (e) { return null; } }
  function put(k, v) { try { if (v == null) localStorage.removeItem(k); else localStorage.setItem(k, JSON.stringify(v)); return true; } catch (e) { return false; } }
  function good(b) { return !!b && typeof b.js === 'string' && typeof b.css === 'string' && b.v > BUILT.v; }
  var st = get('sbz-up-st'); if (!st || typeof st !== 'object') st = {};
  if (!Array.isArray(st.bad)) st.bad = [];
  ['sbz-up', 'sbz-up-prev'].forEach(function (k) { var b = get(k); if (b && (!good(b) || st.bad.indexOf(b.v) >= 0)) put(k, null); });   // più vecchie dell'app: via
  var cand = [get('sbz-up'), get('sbz-up-prev')].filter(function (b) { return good(b) && st.bad.indexOf(b.v) < 0; }).sort(function (a, b) { return b.v - a.v; });
  var use = cand[0] || null;
  if (use && st.ok !== use.v && st.try === use.v && (st.n || 0) >= 2) { st.bad.push(use.v); st.try = null; use = cand[1] || null; }   // due avvii a vuoto
  var UP = window.__SBZ_UP = { v: BUILT.v, nome: BUILT.nome, built: BUILT, src: 'apk', state: 'idle', error: '', last: get('sbz-up-last') || 0, latest: 0, ready: null, apk: APK, fresh: false, note: '' };
  var started = false, failed = false, busy = false, again = 0;
  UP.ok = function () {                 // il gioco chiama questa funzione quando è partito bene
    started = true;
    if (use) { UP.fresh = st.ok !== use.v; st.ok = use.v; st.try = null; st.n = 0; put('sbz-up-st', st); }
  };
  function fail() {
    if (failed || started || !use) return;
    failed = true; st.bad.push(use.v); st.try = null; put('sbz-up-st', st);
    location.reload();
  }
  function bundled() {
