extends Node
class_name OpcionesConstantes

const sfx_bus_name = "SFX"
const music_bus_name = "Musica" 
const config_file_name = "user://options.cfg"

const section_name = "Options" 
const sfx_volume_key_name = "sfx_volume"
const music_volume_key_name = "music_volume" 
# Volumen hasta que el jugador lo cambie en Opciones
const sfx_volume_default = 0.5
const music_volume_default = 0.5
# Antes era "fullscreen", y guardaba "no" aunque el jugador no lo hubiera tocado
const fullscreen_key_name = "pantalla_completa"
const vsync_key = "vsync"
const msaa_2d_key = "msaa_2d" 
