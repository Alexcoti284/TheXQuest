<div align="center">

![The X Quest](docs/banner.png)

**Un RPG de pixel art con exploración, combates por turnos y un guardián al final del camino.**

![Godot 4.3](https://img.shields.io/badge/Godot-4.3-478CBF?logo=godotengine&logoColor=white)
![GDScript](https://img.shields.io/badge/GDScript-355570)
![Plataformas](https://img.shields.io/badge/Web%20%7C%20Windows-2E7D32)

<a href="https://alexcorrea.is-a.dev/thexquest/"><img src="docs/boton-jugar.png" width="300" alt="Jugar en el navegador"></a>
&nbsp;
<a href="https://github.com/Alexcoti284/TheXQuest/releases/latest"><img src="docs/boton-windows.png" width="300" alt="Descargar para Windows"></a>

![Una partida: el bosque, un combate, el templo y el jefe final](docs/partida.gif)

</div>

## El juego

Has heredado los poderes del Sol y de la Luna, y al otro lado del bosque hay un templo. Entre tú y su puerta hay siete mapas, enemigos que aparecen sin avisar y un pato dorado que, por algún motivo, cura.

The X Quest nació en 2024 como proyecto en equipo del ciclo de Desarrollo de Aplicaciones Multiplataforma (DAM) y se revisó a fondo en 2026. Para jugar en el navegador hace falta teclado.

### Explora el bosque

Siete mapas conectados, de la entrada del bosque al templo, con caminos a dos alturas.

**Mantén <kbd>Shift</kbd> para correr:** vas casi al doble de velocidad y correr no hace que salten más combates.

Si encuentras al **pato mágico**, acércate y pulsa <kbd>E</kbd>: te cura y guarda la partida.

<p align="center">
  <img src="docs/bosque.png" width="49%" alt="El protagonista junto al pato mágico, en un claro del bosque">
  <img src="docs/templo.png" width="49%" alt="La entrada del templo, con dos estatuas doradas">
</p>

### Combate por turnos

Los enemigos aparecen de vez en cuando mientras exploras. En cada turno decides tú, y luego les toca a ellos.

<table>
  <tr>
    <td width="33%"><img src="docs/combate.png" alt="Combate contra Manto, con el menú Atacar, Objeto y Huir"></td>
    <td width="33%"><img src="docs/pocion.png" alt="Menú de objetos con tres pociones pequeñas"></td>
    <td width="33%"><img src="docs/victoria.png" alt="Mensaje de victoria con la experiencia ganada"></td>
  </tr>
  <tr>
    <td align="center" valign="top"><b>Elige</b><br>Ataca, usa un objeto o huye. Algunos golpes son críticos.</td>
    <td align="center" valign="top"><b>Aguanta</b><br>Las pociones curan 40 puntos. El enemigo también puede curarse.</td>
    <td align="center" valign="top"><b>Mejora</b><br>Gana experiencia, sube de nivel y, con suerte, consigue otra poción.</td>
  </tr>
</table>

### Derrota al guardián

<table>
  <tr>
    <td width="60%"><img src="docs/jefe.png" alt="Combate contra el Guardián del Templo"></td>
    <td width="40%">
      <b>Guardián del Templo</b><br><br>
      Vida: <b>270</b><br>
      Ataque: <b>25</b><br>
      Se cura: <b>hasta 2 veces</b><br>
      Huir: <b>imposible</b><br>
      Nivel recomendado: <b>5</b>
    </td>
  </tr>
</table>

### Guarda y sigue cuando quieras

<table>
  <tr>
    <td width="40%">
      <b>Tres ranuras de guardado</b><br>
      También funcionan en el navegador.<br><br>
      <b>Opciones</b><br>
      Volumen de música y efectos, pantalla completa, V-Sync y antialiasing.
    </td>
    <td width="60%"><img src="docs/menu.png" alt="Menú con tres ranuras de guardado"></td>
  </tr>
</table>

## Controles

<table>
  <tr>
    <th width="400">Tecla</th>
    <th width="600">Acción</th>
  </tr>
  <tr>
    <td align="center"><kbd>W</kbd> <kbd>A</kbd> <kbd>S</kbd> <kbd>D</kbd> o flechas</td>
    <td>Moverse por los mapas y los menús</td>
  </tr>
  <tr>
    <td align="center"><kbd>Shift</kbd></td>
    <td><b>Correr (mantener pulsado)</b></td>
  </tr>
  <tr>
    <td align="center"><kbd>Espacio</kbd> o <kbd>Enter</kbd></td>
    <td>Confirmar, pasar mensajes y animaciones del combate (también con clic) y saltar la intro</td>
  </tr>
  <tr>
    <td align="center"><kbd>E</kbd></td>
    <td>Curarse y guardar junto al pato mágico</td>
  </tr>
  <tr>
    <td align="center"><kbd>K</kbd> / <kbd>L</kbd></td>
    <td>Guardar / cargar partida</td>
  </tr>
  <tr>
    <td align="center"><kbd>Esc</kbd></td>
    <td>Abrir y cerrar la pausa</td>
  </tr>
</table>

## Cómo está hecho

Hecho con **Godot 4.3** y **GDScript**. Este es el recorrido de una partida:

![Intro, menú y mapas; de los mapas se va y se vuelve del combate, y se llega al jefe final y a la pantalla final](docs/diagrama.png)

<table>
  <tr>
    <th width="300">Carpeta</th>
    <th width="700">Contenido</th>
  </tr>
  <tr>
    <td><code>Escenas/</code></td>
    <td>Mapas, combate, menús, HUD y personajes</td>
  </tr>
  <tr>
    <td><code>Scripts/</code></td>
    <td>Lógica del juego</td>
  </tr>
  <tr>
    <td><code>Nodes/</code></td>
    <td>Piezas reutilizables del menú</td>
  </tr>
  <tr>
    <td><code>Assets/</code></td>
    <td>Gráficos, música, efectos, vídeos y fuentes</td>
  </tr>
  <tr>
    <td><code>inventario/</code></td>
    <td>Objetos del juego, como recursos de Godot</td>
  </tr>
  <tr>
    <td><code>web/</code></td>
    <td>Página web, con la demo jugable</td>
  </tr>
</table>

Todos los mapas comparten un mismo script, `Scripts/Mapas/mapa.gd`, y el combate está en `Scripts/combate.gd`.

<details>
<summary><b>Scripts globales (autoload)</b></summary>

<br>

Guardan los datos que se comparten entre escenas:

<table>
  <tr>
    <th width="300">Autoload</th>
    <th width="700">Función</th>
  </tr>
  <tr>
    <td><code>PlayerStats</code></td>
    <td>Vida, nivel, experiencia y objetos</td>
  </tr>
  <tr>
    <td><code>PlayerPosition</code></td>
    <td>Mapa y posición actuales, viajes entre mapas</td>
  </tr>
  <tr>
    <td><code>Partidas</code></td>
    <td>Guardar, cargar y borrar partidas en JSON</td>
  </tr>
  <tr>
    <td><code>GameState</code></td>
    <td>Indica si el próximo combate es el del jefe</td>
  </tr>
  <tr>
    <td><code>AudioPlayer</code></td>
    <td>Música y efectos de sonido</td>
  </tr>
  <tr>
    <td><code>ManagerDeMenu</code></td>
    <td>Carga las opciones y configura el mando y la pausa</td>
  </tr>
</table>

</details>

## Ejecutar el proyecto

1. Instala [Godot 4.3](https://godotengine.org/download/archive/4.3-stable/) (versión estándar, no .NET).
2. Clona el repositorio:

   ```bash
   git clone https://github.com/Alexcoti284/TheXQuest.git
   ```

3. En Godot, pulsa **Importar** y selecciona `project.godot`.
4. Cuando termine la primera importación, pulsa <kbd>F5</kbd>.

> [!NOTE]
> La primera vez pueden salir errores de recursos no importados. Es normal.

<details>
<summary><b>Exportar para Windows</b></summary>

<br>

1. Crea la carpeta `build/` si no existe.
2. En Godot, ve a **Proyecto → Exportar** y elige **TheXQuest**. La primera vez pide descargar las plantillas.
3. El `.exe` se guarda en `build/`.

</details>

## Equipo

- **Álex Correa** · [@Alexcoti284](https://github.com/Alexcoti284)
- **Manel Pando** · [@Yurdat](https://github.com/Yurdat)
- **Marcel Lejk** · [@marcelosans](https://github.com/marcelosans)

## Créditos y aviso legal

Los gráficos, los vídeos y las canciones «Subaru's Plea» y «Zero's Theme» proceden de ***Far East of Eden: Tengai Makyou Zero*** y pertenecen a sus respectivos propietarios. The X Quest es un proyecto educativo sin ánimo de lucro y no tiene relación con ellos.

- **Música de los combates:** «8 Bit RPG Battle», de [Epic Music Journey](https://www.youtube.com/watch?v=uIfD2BKaD2k).
- **Fuentes:** VP Pixel, de Val Kalinic (VP Type), y M PLUS Rounded 1c, con [licencia abierta](web/fuentes/M-PLUS-LICENSE.txt).
