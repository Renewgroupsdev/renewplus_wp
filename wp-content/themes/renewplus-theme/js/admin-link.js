(function () {
  var cfg = window.rpLinkCfg || { pages: [], home: '' };
  var field = null, s = 0, e = 0, btn, pop, urlIn, nfRow, nf, listId = 'rp-link-pages';

  function skip(el) {
    var k = ((el.name || '') + ' ' + (el.id || '') + ' ' + (el.getAttribute('data-customize-setting-link') || '')).toLowerCase();
    return /url|image|photo|phone|email|slug|link|icon|color|password|search/.test(k) || el.type === 'url' || el.readOnly || el.disabled;
  }
  function ok(el) {
    if (!el || !el.tagName) return false;
    if (el.tagName === 'TEXTAREA') return !skip(el) && el.id !== 'content' && !el.closest('.wp-editor-wrap') && !el.closest('.block-editor-writing-flow');
    if (el.tagName === 'INPUT' && (el.type === 'text' || !el.type)) return !skip(el);
    return false;
  }
  function build() {
    if (btn) return;
    var dl = document.createElement('datalist');
    dl.id = listId;
    cfg.pages.forEach(function (p) {
      var o = document.createElement('option');
      o.value = p[1];
      o.label = p[0];
      dl.appendChild(o);
    });
    document.body.appendChild(dl);

    btn = document.createElement('button');
    btn.type = 'button';
    btn.textContent = '🔗 Add link';
    btn.style.cssText = 'position:absolute;z-index:999999;display:none;background:#0a4a88;color:#fff;border:0;border-radius:4px;padding:5px 10px;font:600 12px/1 sans-serif;cursor:pointer;box-shadow:0 2px 8px rgba(0,0,0,.3)';
    btn.addEventListener('mousedown', function (ev) { ev.preventDefault(); });
    btn.addEventListener('click', openPop);
    document.body.appendChild(btn);

    pop = document.createElement('div');
    pop.style.cssText = 'position:absolute;z-index:1000000;display:none;width:340px;background:#fff;border:1px solid #c3c4c7;border-radius:6px;padding:12px;box-shadow:0 6px 24px rgba(0,0,0,.25);font:13px sans-serif;color:#1d2327';
    pop.innerHTML =
      '<div style="font-weight:600;margin-bottom:6px">Link for: <span id="rp-l-txt" style="color:#0a4a88"></span></div>' +
      '<input type="text" id="rp-l-url" list="' + listId + '" placeholder="Paste URL or type to search pages" style="width:100%;box-sizing:border-box;margin-bottom:6px">' +
      '<div id="rp-l-type" style="font-size:12px;color:#646970;margin-bottom:6px"></div>' +
      '<label id="rp-l-nfr" style="display:none;font-size:12px;margin-bottom:8px"><input type="checkbox" id="rp-l-nf"> Nofollow (outbound only)</label>' +
      '<div style="display:flex;gap:6px;justify-content:flex-end"><button type="button" class="button" id="rp-l-x">Cancel</button><button type="button" class="button button-primary" id="rp-l-ok">Apply</button></div>';
    document.body.appendChild(pop);
    urlIn = pop.querySelector('#rp-l-url');
    nf = pop.querySelector('#rp-l-nf');
    nfRow = pop.querySelector('#rp-l-nfr');
    urlIn.addEventListener('input', typeHint);
    urlIn.addEventListener('keydown', function (ev) {
      if (ev.key === 'Enter') { ev.preventDefault(); apply(); }
      if (ev.key === 'Escape') close();
    });
    pop.querySelector('#rp-l-ok').addEventListener('click', apply);
    pop.querySelector('#rp-l-x').addEventListener('click', close);
  }
  function host(u) {
    try { return new URL(u).hostname.replace(/^www\./, ''); } catch (x) { return ''; }
  }
  function isExt(u) {
    if (!/^https?:\/\//i.test(u)) return false;
    var h = host(u);
    return h !== host(cfg.home) && h !== location.hostname.replace(/^www\./, '');
  }
  function typeHint() {
    var u = urlIn.value.trim(), ext = isExt(u);
    pop.querySelector('#rp-l-type').textContent = !u ? '' : (ext ? 'Outbound link: opens in a new tab' : 'Internal link: same tab');
    nfRow.style.display = ext ? 'block' : 'none';
  }
  function place(el, node, dy) {
    var r = el.getBoundingClientRect();
    node.style.left = Math.max(8, r.left + window.scrollX) + 'px';
    node.style.top = (r.top + window.scrollY + dy) + 'px';
  }
  function show() {
    if (!field) return;
    build();
    var sel = field.value.substring(field.selectionStart, field.selectionEnd);
    if (!sel.trim()) { btn.style.display = 'none'; return; }
    s = field.selectionStart;
    e = field.selectionEnd;
    place(field, btn, -30);
    btn.style.display = 'block';
  }
  function openPop() {
    pop.querySelector('#rp-l-txt').textContent = field.value.substring(s, e);
    urlIn.value = '';
    nf.checked = false;
    typeHint();
    place(field, pop, -8);
    pop.style.display = 'block';
    btn.style.display = 'none';
    setTimeout(function () { urlIn.focus(); }, 0);
  }
  function close() {
    if (pop) pop.style.display = 'none';
    if (btn) btn.style.display = 'none';
    if (field) field.focus();
  }
  function apply() {
    var u = urlIn.value.trim();
    if (!u) { urlIn.focus(); return; }
    if (!/^(https?:\/\/|\/|#|mailto:|tel:)/i.test(u)) {
      u = /^[\w.-]+\.[a-z]{2,}(\/|$)/i.test(u) ? 'https://' + u : '/' + u.replace(/^\/+/, '');
    }
    if (cfg.home && u.indexOf(cfg.home) === 0) u = '/' + u.substring(cfg.home.length).replace(/^\/+/, '');
    var sel = field.value.substring(s, e).replace(/[\[\]]/g, '');
    var md = '[' + sel + '](' + u.replace(/\)/g, '%29') + (isExt(u) && nf.checked ? '|nofollow' : '') + ')';
    field.value = field.value.substring(0, s) + md + field.value.substring(e);
    field.selectionStart = field.selectionEnd = s + md.length;
    ['input', 'change'].forEach(function (n) { field.dispatchEvent(new Event(n, { bubbles: true })); });
    if (window.jQuery) window.jQuery(field).trigger('change');
    close();
  }
  document.addEventListener('mouseup', function (ev) {
    var t = ev.target;
    if (pop && pop.contains(t)) return;
    if (ok(t)) { field = t; setTimeout(show, 0); }
    else if (btn && t !== btn) btn.style.display = 'none';
  });
  document.addEventListener('keyup', function (ev) {
    if (ev.shiftKey && ok(ev.target)) { field = ev.target; setTimeout(show, 0); }
  });
})();
