class_name Pantalla
# Pone el juego a pantalla completa o en una ventana con bordes, siempre en el
# monitor en el que está abierto.


static func aplicar(completa: bool):
	if completa:
		DisplayServer.window_set_mode(DisplayServer.WINDOW_MODE_EXCLUSIVE_FULLSCREEN)
		return
	var monitor = DisplayServer.window_get_current_screen()
	DisplayServer.window_set_mode(DisplayServer.WINDOW_MODE_WINDOWED)
	if OS.has_feature("web"):
		return
	# Centrada y al 80 % del espacio libre, para que quepa entera en cualquier monitor
	var libre = DisplayServer.screen_get_usable_rect(monitor)
	var lado = int(min(libre.size.x / 16.0, libre.size.y / 9.0) * 0.8)
	var medida = Vector2i(16, 9) * lado
	DisplayServer.window_set_size(medida)
	DisplayServer.window_set_position(libre.position + (libre.size - medida) / 2)


# En el navegador se empieza dentro de la página
static func completa_por_defecto() -> bool:
	return not OS.has_feature("web")
