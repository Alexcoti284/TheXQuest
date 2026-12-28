extends Node
#Loads options like volume and graphic options on game startup

var config = ConfigFile.new()

# Loads settings from config file. Loads with standard values if settings not 
# existing
func load_settings():
	var err = config.load(OpcionesConstantes.config_file_name)
	
	var sfx_bus_index = AudioServer.get_bus_index(OpcionesConstantes.sfx_bus_name)
	var music_bus_index = AudioServer.get_bus_index(OpcionesConstantes.music_bus_name)
	
	if err != OK:
		AudioServer.set_bus_volume_db(sfx_bus_index, linear_to_db(OpcionesConstantes.sfx_volume_default))
		AudioServer.set_bus_volume_db(music_bus_index, linear_to_db(OpcionesConstantes.music_volume_default))
		return
	
	var sfx_volume = linear_to_db(config.get_value(OpcionesConstantes.section_name, OpcionesConstantes.sfx_volume_key_name, OpcionesConstantes.sfx_volume_default))
	var music_volume = linear_to_db(config.get_value(OpcionesConstantes.section_name, OpcionesConstantes.music_volume_key_name, OpcionesConstantes.music_volume_default))
	var fullscreen = config.get_value(OpcionesConstantes.section_name, OpcionesConstantes.fullscreen_key_name, Pantalla.completa_por_defecto())
	var vsync = config.get_value(OpcionesConstantes.section_name, OpcionesConstantes.vsync_key, true)
	var msaa_2d = config.get_value(OpcionesConstantes.section_name, OpcionesConstantes.msaa_2d_key, 0)
	
	AudioServer.set_bus_volume_db(sfx_bus_index, sfx_volume)
	AudioServer.set_bus_volume_db(music_bus_index, music_volume)
	# El juego ya arranca a pantalla completa, y el navegador no deja ponerla sin un clic
	if not fullscreen and not OS.has_feature("web"):
		Pantalla.aplicar(false)
	
	if vsync:
		DisplayServer.window_set_vsync_mode(DisplayServer.VSYNC_ENABLED)
	else:
		DisplayServer.window_set_vsync_mode(DisplayServer.VSYNC_DISABLED)
		
	set_msaa("msaa_2d", msaa_2d)
	
func _ready():
	load_settings()

func set_msaa(mode, index):
	match index:
		0:
			get_viewport().set(mode, Viewport.MSAA_DISABLED)
		1:
			get_viewport().set(mode, Viewport.MSAA_2X)
		2:
			get_viewport().set(mode, Viewport.MSAA_4X)
		3:
			get_viewport().set(mode, Viewport.MSAA_8X)
