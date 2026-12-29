<div align="center">

![The X Quest](docs/banner.png)

**Un RPG de pixel art con exploración, combates por turnos y un guardián al final del camino.**

![Godot 4.3](https://img.shields.io/badge/Godot-4.3-478CBF?logo=godotengine&logoColor=white)
![GDScript](https://img.shields.io/badge/GDScript-355570)
![Plataformas](https://img.shields.io/badge/Web%20%7C%20Windows-2E7D32)

### [▶ Jugar en el navegador](https://alexcorrea.is-a.dev/thexquest/) · [Descargar para Windows](https://github.com/Alexcoti284/TheXQuest/releases/latest)

![Una partida: el bosque, un combate, el templo y el jefe final](docs/partida.gif)

</div>

## El juego

Has heredado los poderes del Sol y de la Luna, y al otro lado del bosque hay un templo. Entre tú y su puerta hay siete mapas, enemigos que aparecen sin avisar y un pato dorado que, por algún motivo, cura.

The X Quest nació en 2024 como proyecto en equipo del ciclo de Desarrollo de Aplicaciones Multiplataforma (DAM) y se revisó a fondo en 2026. Para jugar en el navegador hace falta teclado.

### Explora el bosque

Siete mapas conectados, de la entrada del bosque al templo, con caminos a dos alturas. Si encuentras al **pato mágico**, acércate y pulsa <kbd>E</kbd>: te cura y guarda la partida.

<p align="center">
  <img src="docs/bosque.png" width="49%" alt="El protagonista en un camino del bosque, junto a un estanque">
  <img src="docs/templo.png" width="49%" alt="La entrada del templo, con dos estatuas doradas">
</p>

### Combate por turnos

<img src="docs/combate.png" align="left" width="50%" alt="Combate contra Manto, con el menú Atacar, Objeto y Huir">

Ataca, usa una poción o huye. Hay golpes críticos, y los enemigos malheridos pueden curarse o escapar.

Cada victoria da experiencia para subir de nivel y, con suerte, una poción.

<br clear="both">

### Derrota al guardián

<img src="docs/jefe.png" align="right" width="50%" alt="Combate contra el Guardián del Templo">

El **Guardián del Templo** tiene 240 puntos de vida, y de este combate no se puede huir.

Conviene llegar al nivel 4.

<br clear="both">

### Guarda y sigue cuando quieras

<img src="docs/menu.png" align="left" width="50%" alt="Menú con tres ranuras de guardado">

Tres ranuras de guardado, también en el navegador.

En las opciones se ajustan el volumen de la música y de los efectos, la pantalla completa, el V-Sync y el antialiasing.

<br clear="both">

## Controles

| Tecla | Acción |
|:---:|---|
| <kbd>W</kbd> <kbd>A</kbd> <kbd>S</kbd> <kbd>D</kbd> o flechas | Moverse |
| <kbd>Espacio</kbd> o <kbd>Enter</kbd> | Confirmar en menús y combate, saltar la intro |
| <kbd>E</kbd> | Curarse y guardar junto al pato mágico |
| <kbd>K</kbd> / <kbd>L</kbd> | Guardar / cargar partida |
| <kbd>Esc</kbd> | Abrir y cerrar la pausa |

## Cómo está hecho

El juego usa **Godot 4.3** y **GDScript**. La web es HTML, CSS y JavaScript sin librerías, y está en español, catalán, inglés y polaco.

```mermaid
flowchart LR
    Intro --> Menú --> Mapas
    Mapas <--> Combate
    Mapas --> Jefe[Jefe final] --> Final[Pantalla final]
```

| Carpeta | Contenido |
|---|---|
| `Escenas/` | Mapas, combate, menús, HUD y personajes |
| `Scripts/` | Lógica del juego |
| `Nodes/` | Piezas reutilizables del menú |
| `Assets/` | Gráficos, música, efectos, vídeos y fuentes |
| `inventario/` | Objetos del juego, como recursos de Godot |
| `web/` | Página web, con la demo jugable |

Todos los mapas comparten un mismo script, `Scripts/Mapas/mapa.gd`, y el combate está en `Scripts/combate.gd`.

<details>
<summary><b>Scripts globales (autoload)</b></summary>

<br>

Guardan los datos que se comparten entre escenas:

| Autoload | Función |
|---|---|
| `PlayerStats` | Vida, nivel, experiencia y objetos |
| `PlayerPosition` | Mapa y posición actuales, viajes entre mapas |
| `Partidas` | Guardar, cargar y borrar partidas en JSON |
| `GameState` | Indica si el próximo combate es el del jefe |
| `AudioPlayer` | Música y efectos de sonido |
| `ManagerDeMenu` | Carga las opciones y configura el mando y la pausa |

</details>

## Ejecutar el proyecto

### El juego

1. Instala [Godot 4.3](https://godotengine.org/download/archive/4.3-stable/) (versión estándar, no .NET).
2. Clona el repositorio:

   ```bash
   git clone https://github.com/Alexcoti284/TheXQuest.git
   ```

3. En Godot, pulsa **Importar** y selecciona `project.godot`.
4. Cuando termine la primera importación, pulsa <kbd>F5</kbd>.

> [!NOTE]
> La primera vez pueden salir errores de recursos no importados. Es normal.

### La web

```bash
python -m http.server 8000 --directory web
```

Abre `http://localhost:8000`. Si abres `index.html` con doble clic, el juego no carga.

<details>
<summary><b>Exportar y publicar</b></summary>

<br>

En Godot, ve a **Proyecto → Exportar** (la primera vez pide descargar las plantillas) y elige una opción:

- **TheXQuest:** el `.exe` de Windows, en `build/`. Crea antes la carpeta si no existe.
- **Web:** la versión para navegador, en `web/jugar/`. No lleva la intro en vídeo porque pesa demasiado. Hay que volver a exportarla cuando cambia el juego.

Para publicar la web, `web/Dockerfile` la sirve con Nginx y el juego comprimido (de 35 a unos 8 MB).

</details>

## Equipo

- **Álex Correa** · [@Alexcoti284](https://github.com/Alexcoti284)
- **Manel Pando** · [@Yurdat](https://github.com/Yurdat)
- **Marcel Lejk** · [@marcelosans](https://github.com/marcelosans)

## Créditos y aviso legal

Los gráficos y vídeos proceden de ***Far East of Eden: Tengai Makyou Zero*** y pertenecen a sus respectivos propietarios. The X Quest es un proyecto educativo sin ánimo de lucro y no tiene relación con ellos.
