(function () {
  // Preload the wasm payload in parallel with bootstrap parsing, but only
  // on browsers that will actually use the skwasm build (others would
  // waste ~1.8MB). Same fetch mode the Flutter loader uses, so the
  // preload is reused, not downloaded twice.
  try {
    var gc = WebAssembly.validate(new Uint8Array([0,97,115,109,1,0,0,0,1,5,1,95,1,120,0]));
    if (gc) {
      ['main.dart.wasm', 'canvaskit/skwasm.wasm'].forEach(function (href) {
        var l = document.createElement('link');
        l.rel = 'preload'; l.as = 'fetch'; l.type = 'application/wasm';
        l.href = href; l.crossOrigin = 'anonymous';
        document.head.appendChild(l);
      });
      var m = document.createElement('link');
      m.rel = 'preload'; m.as = 'script'; m.href = 'main.dart.mjs';
      document.head.appendChild(m);
    }
  } catch (e) {}

  var done = false;
  function hide() {
    if (done) return;
    done = true;
    var el = document.getElementById('splash');
    if (el) {
      el.style.opacity = '0';
      setTimeout(function () { el.remove(); }, 300);
    }
  }
  // Hide only after the complete hero (photo + stats, built in frame
  // one) has actually painted: first-frame event + two animation frames.
  window.addEventListener('flutter-first-frame', function () {
    requestAnimationFrame(function () { requestAnimationFrame(hide); });
  });
  // Safety net only; never reveal a black void before the app paints.
  setTimeout(hide, 8000);
})();

// Google Analytics 4 (deferred well past startup: idle time, min 6s,
// so it never competes with the wasm download/compile)
window.dataLayer = window.dataLayer || [];
function gtag() { dataLayer.push(arguments); }
gtag('js', new Date());
gtag('config', 'G-HWKXYH3S31');
(function () {
  var gaLoaded = false;
  function loadGA() {
    if (gaLoaded) return;
    gaLoaded = true;
    var s = document.createElement('script');
    s.async = true;
    s.src = 'https://www.googletagmanager.com/gtag/js?id=G-HWKXYH3S31';
    document.head.appendChild(s);
  }
  window.addEventListener('load', function () {
    setTimeout(function () {
      if ('requestIdleCallback' in window) {
        requestIdleCallback(loadGA, { timeout: 4000 });
      } else {
        loadGA();
      }
    }, 6000);
  });
})();
