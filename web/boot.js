(function () {
  var done = false;
  function hide() {
    if (done) return;
    done = true;
    var el = document.getElementById('splash');
    if (el) {
      el.style.opacity = '0';
      setTimeout(function () { el.remove(); }, 520);
    }
  }
  window.addEventListener('flutter-first-frame', function () {
    requestAnimationFrame(function () {
      requestAnimationFrame(function () { setTimeout(hide, 450); });
    });
  });
  setTimeout(hide, 12000);
})();

// Google Analytics 4 (deferred: interaction or 4s after load)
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
  window.addEventListener('load', function () { setTimeout(loadGA, 4000); });
  ['pointerdown', 'keydown', 'touchstart'].forEach(function (e) {
    window.addEventListener(e, loadGA, { once: true, passive: true });
  });
})();
