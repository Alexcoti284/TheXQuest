# TheXQuest

RPG 2D con exploración, combates por turnos y un jefe final, hecho con **Godot 4.3** y GDScript como proyecto de clase de DAM (diciembre de 2024).

**[Jugar en el navegador](https://alexcorrea.is-a.dev/thexquest/)** (hace falta teclado)

| | |
|---|---|
| ![Menú con partidas guardadas](docs/menu.png) | ![Entrada al templo](docs/templo.png) |
| ![Combate por turnos](docs/combate.png) | ![Jefe final](docs/jefe.png) |

## Cómo ejecutarlo

1. Instala [Godot 4.3](https://godotengine.org/download/archive/4.3-stable/) (versión estándar, no .NET).
2. Clona el repositorio.
3. En Godot: **Importar** → selecciona `project.godot`.
4. Espera a que termine la primera importación y pulsa **F5**. Los errores de recursos no importados que salgan esa primera vez son normales.

Para exportar el juego, ve a **Proyecto → Exportar** (la primera vez, Godot pide descargar las plantillas) y elige una de estas opciones:

- **TheXQuest:** el `.exe` de Windows, en `build/` (créala antes si no existe).
- **Web:** la versión para navegador, en `web/jugar/`. No lleva la intro en vídeo porque pesa demasiado. Hay que volver a exportarla cuando cambia el juego.

## Controles

| Tecla | Acción |
|---|---|
| WASD / flechas | Moverse |
| E | Curarse y guardar junto al pato mágico |
| K / L | Guardar / cargar partida |
| Esc | Abrir y cerrar la pausa |
| Espacio / Enter | Confirmar en menús y combate; saltar la intro |

## Qué incluye

- **7 mapas** conectados, con zonas a dos alturas.
- **Combate por turnos** con encuentros aleatorios: atacar, usar objetos o huir, con golpes críticos y enemigos que se curan o escapan.
- **Progresión:** experiencia, niveles y pociones que sueltan los enemigos.
- **Jefe final** en la puerta del templo. Conviene llegar al nivel 3 o más.
- **3 ranuras de guardado** en JSON.
- **Opciones** de volumen de música y efectos, pantalla completa, V-Sync y antialiasing.

## Cómo está hecho

`Intro → Menú → Mapas ⇄ Combate → Jefe → Pantalla final`

| Carpeta | Contenido |
|---|---|
| `Escenas/` | Mapas, combate, menús, HUD y personajes |
| `Scripts/` | Lógica del juego |
| `Nodes/` | Piezas reutilizables del menú |
| `Assets/` | Gráficos, música, efectos, vídeos y fuentes |
| `inventario/` | Objetos del juego, como recursos de Godot |
| `web/` | Página web del juego, con la demo jugable |

Los datos que se comparten entre escenas están en scripts globales (autoload):

| Autoload | Función |
|---|---|
| `PlayerStats` | Vida, nivel, experiencia y objetos |
| `PlayerPosition` | Mapa y posición actuales; viajes entre mapas |
| `Partidas` | Guardar, cargar y borrar partidas |
| `GameState` | Indica si el próximo combate es el del jefe |
| `AudioPlayer` | Música y efectos de sonido |
| `ManagerDeMenu` | Carga las opciones y configura el mando y la pausa |

Todos los mapas usan el mismo script, `Scripts/Mapas/mapa.gd`. El combate está en `Scripts/combate.gd`.

## Página web

Está en `web/` y es HTML, CSS y JavaScript sin librerías, en español, catalán, inglés y polaco. La demo solo se descarga al pulsar **Jugar**.

Para verla en local: `python -m http.server 8000 --directory web` y abre `http://localhost:8000`. Si se abre `index.html` con doble clic, el juego no carga.

Para publicarla, `web/Dockerfile` la sirve con Nginx y el juego comprimido (de 35 a unos 8 MB).

## Autores

Proyecto en equipo de **Álex Correa** ([Alexcoti284](https://github.com/Alexcoti284)), **Manel Pando** y **Marcel Lejk**. El historial original está en [Projecte-Joc](https://github.com/marcelosans/Projecte-Joc) (juego) y [Projecte-Web](https://github.com/marcelosans/Projecte-Web) (web).

Esta versión, de diciembre de 2026, es una revisión posterior a la entrega: corrige errores y añade el guardado, los objetos, el templo, el jefe final y la versión web.

Los gráficos y vídeos son de *Far East of Eden: Tengai Makyou Zero* y pertenecen a sus propietarios. Se usan solo con fines educativos y sin ánimo de lucro.
