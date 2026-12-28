// --- Juego: solo se descarga cuando alguien pulsa "Jugar" ---
const pantalla = document.getElementById('pantalla');
const btnJugar = document.getElementById('btn-jugar');
const btnCompleta = document.getElementById('btn-completa');

document.getElementById('portada').addEventListener('click', () => btnJugar.click());

btnJugar.addEventListener('click', () => {
  let juego = pantalla.querySelector('iframe');
  if (!juego) {
    juego = document.createElement('iframe');
    juego.src = 'jugar/index.html';
    juego.title = 'The X Quest';
    juego.allow = 'autoplay; fullscreen; gamepad';
    juego.addEventListener('load', () => juego.contentWindow.focus());
    pantalla.replaceChildren(juego);
    btnCompleta.disabled = !pantalla.requestFullscreen;
    pararMusica();
  }
  pantalla.scrollIntoView({ block: 'center' });
  juego.focus();
});

btnCompleta.addEventListener('click', async () => {
  try {
    await pantalla.requestFullscreen();
  } catch { /* el navegador no lo permite: se sigue jugando en la página */ }
  pantalla.querySelector('iframe').focus();
});

// --- Música ---
const audio = new Audio();
audio.loop = true;
const pistas = document.querySelectorAll('[data-pista]');

function pararMusica() {
  audio.pause();
  pistas.forEach(p => p.setAttribute('aria-pressed', 'false'));
}

pistas.forEach(boton => boton.addEventListener('click', () => {
  const sonando = boton.getAttribute('aria-pressed') === 'true';
  pararMusica();
  if (sonando) return;
  audio.src = boton.dataset.pista;
  audio.play().then(() => boton.setAttribute('aria-pressed', 'true')).catch(() => {});
}));

// --- Idiomas: el español está en el HTML, el resto en idiomas.js ---
const selector = document.getElementById('idioma');
const textos = document.querySelectorAll('[data-i18n]');
const etiquetas = document.querySelectorAll('[data-i18n-aria]');
IDIOMAS.es = {};
textos.forEach(e => { IDIOMAS.es[e.dataset.i18n] = e.textContent; });
etiquetas.forEach(e => { IDIOMAS.es[e.dataset.i18nAria] = e.getAttribute('aria-label'); });

function cambiarIdioma(idioma) {
  const t = IDIOMAS[idioma];
  textos.forEach(e => { e.textContent = t[e.dataset.i18n] ?? IDIOMAS.es[e.dataset.i18n]; });
  etiquetas.forEach(e => e.setAttribute('aria-label', t[e.dataset.i18nAria] ?? IDIOMAS.es[e.dataset.i18nAria]));
  document.documentElement.lang = idioma === 'cat' ? 'ca' : idioma;
  selector.value = idioma;
}

function idiomaInicial() {
  try {
    const guardado = localStorage.getItem('idioma');
    if (IDIOMAS[guardado]) return guardado;
  } catch { /* sin almacenamiento */ }
  const navegador = navigator.language.slice(0, 2);
  if (navegador === 'ca') return 'cat';
  return IDIOMAS[navegador] ? navegador : 'en';
}

selector.addEventListener('change', () => {
  cambiarIdioma(selector.value);
  try { localStorage.setItem('idioma', selector.value); } catch { /* sin almacenamiento */ }
});
cambiarIdioma(idiomaInicial());
