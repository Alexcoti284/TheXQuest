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
const widget = document.getElementById('musica');
const btnMusica = document.getElementById('btn-musica');
const pistas = document.querySelectorAll('[data-pista]');
let pista = pistas[0];

function pintarMusica(sonando) {
  widget.classList.toggle('sonando', sonando);
  btnMusica.setAttribute('aria-pressed', sonando);
  document.getElementById('musica-parada').hidden = sonando;
  document.getElementById('musica-sonando').hidden = !sonando;
  pistas.forEach(p => p.setAttribute('aria-pressed', p === pista));
}

function sonarMusica() {
  if (audio.getAttribute('src') !== pista.dataset.pista) audio.src = pista.dataset.pista;
  audio.volume = pista.dataset.volumen;
  pintarMusica(true);
  audio.play().catch(error => {
    // AbortError: se ha pausado o cambiado de pista antes de que cargara
    if (error.name !== 'AbortError') pararMusica();
  });
}

function pararMusica() {
  audio.pause();
  pintarMusica(false);
}

btnMusica.addEventListener('click', () => (audio.paused ? sonarMusica() : pararMusica()));
pistas.forEach(boton => boton.addEventListener('click', () => {
  pista = boton;
  sonarMusica();
}));
// Pausa o reanuda desde las teclas multimedia o el propio navegador
audio.addEventListener('pause', () => pintarMusica(!audio.paused));
audio.addEventListener('play', () => pintarMusica(!audio.paused));

// --- Menú: marca la sección que se está viendo ---
const enlaces = document.querySelectorAll('.barra nav a');
const observador = new IntersectionObserver(entradas => entradas.forEach(({ target, isIntersecting }) => {
  const enlace = [...enlaces].find(e => e.hash === '#' + target.id);
  if (isIntersecting) enlace.setAttribute('aria-current', 'true');
  else enlace.removeAttribute('aria-current');
}), { rootMargin: '-45% 0px -55% 0px' });
enlaces.forEach(e => observador.observe(document.querySelector(e.hash)));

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
