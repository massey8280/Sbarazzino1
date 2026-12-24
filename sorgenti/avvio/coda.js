
  }
  if (use) {
    if (st.ok !== use.v) { st.n = st.try === use.v ? (st.n || 0) + 1 : 1; st.try = use.v; }
    put('sbz-up-st', st);
    UP.v = use.v; UP.nome = String(use.nome || use.v); UP.src = 'rete'; UP.note = String(use.note || '');
    try {
      var css = document.createElement('style'); css.textContent = use.css;
      var link = document.querySelector('link[rel="stylesheet"]');
      document.head.appendChild(css); if (link) link.disabled = true;
      var s = document.createElement('script');
      s.src = URL.createObjectURL(new Blob([use.js], { type: 'text/javascript' }));
      s.onerror = fail; document.head.appendChild(s);
      setTimeout(fail, 6000);
    } catch (e) { fail(); }
  } else { put('sbz-up-st', st); bundled(); }

  function set(s, err) { UP.state = s; UP.error = err || ''; try { window.dispatchEvent(new Event('sbz-update')); } catch (e) { } }
  function json(u) {
    return fetch(u + '?t=' + Math.floor(Date.now() / 60000), { cache: 'no-store', credentials: 'omit' })
      .then(function (r) { if (!r.ok) throw new Error('HTTP ' + r.status); return r.json(); });
  }
  function bytes(s) { var b = atob(s), a = new Uint8Array(b.length); for (var i = 0; i < b.length; i++) a[i] = b.charCodeAt(i); return a; }
  function verify(b) {                 // accetta solo ciò che è firmato con la chiave di chi pubblica
    if (!b || typeof b.js !== 'string' || typeof b.css !== 'string' || typeof b.firma !== 'string' || typeof b.nome !== 'string' || !(b.v > 0)) throw new Error('formato');
    var data = new TextEncoder().encode(b.v + '\n' + b.nome + '\n' + b.js + '\n' + b.css);
    return crypto.subtle.importKey('spki', bytes(KEY), { name: 'ECDSA', namedCurve: 'P-256' }, false, ['verify'])
      .then(function (k) { return crypto.subtle.verify({ name: 'ECDSA', hash: 'SHA-256' }, k, bytes(b.firma), data); })
      .then(function (ok) { if (!ok) throw new Error('firma'); return b; });
  }
  UP.check = function () {
    if (busy) return Promise.resolve(UP);
    busy = true; set('checking');
    return json(BASE + 'versione.json').then(function (m) {
      UP.last = Date.now(); put('sbz-up-last', UP.last);
      var v = m && m.v | 0; UP.latest = v;
      if (!(v > UP.v)) { again = 0; set(UP.ready ? 'ready' : 'current'); return; }
      if (UP.ready && UP.ready.v === v) { set('ready'); return; }
      if (st.bad.indexOf(v) >= 0) { set('bad'); return; }
      if ((m.shell | 0) > BUILT.shell) { set('apk'); return; }
      if (typeof m.file !== 'string' || !/^[A-Za-z0-9._-]{1,80}$/.test(m.file)) throw new Error('formato');
      set('downloading');
      return json(BASE + m.file).then(verify).then(function (b) {
        if (b.v !== v) throw new Error('versione');
        var rec = { v: b.v, nome: b.nome, js: b.js, css: b.css, note: String(m.note || '').slice(0, 300) }, cur = get('sbz-up');
        if (good(cur) && st.ok === cur.v) put('sbz-up-prev', cur);          // tengo l'ultima che funzionava
        if (!put('sbz-up', rec)) { put('sbz-up-prev', null); if (!put('sbz-up', rec)) throw new Error('spazio'); }
        UP.ready = { v: b.v, nome: b.nome, note: rec.note }; again = 0; set('ready');
      });
    }).catch(function (e) {
      set('error', (e && e.message) || 'rete');
      if (again++ < 3) setTimeout(UP.check, 45000 * again);          // riprovo da solo: 45 s, 90 s, poi 135 s
    }).then(function () { busy = false; return UP; });
  };
  UP.restart = function () { location.reload(); };
  setTimeout(UP.check, 3000);
  setInterval(function () { if (!document.hidden) UP.check(); }, 3 * 3600 * 1000);
  document.addEventListener('visibilitychange', function () { if (!document.hidden && Date.now() - UP.last > 5 * 60000) UP.check(); });
})();
