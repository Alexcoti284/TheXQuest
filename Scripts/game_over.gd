extends Control


func _ready():
	$SalirJuego.visible = not OS.has_feature("web")
	$RetryButton2.grab_focus()


func _on_retry_button_2_pressed() -> void:
	if not Partidas.cargar():
		Partidas.nueva(Partidas.ranura)


func _on_volver_menu_pressed() -> void:
	get_tree().change_scene_to_file("res://Escenas/Menu/MenuInicio.tscn")


func _on_salir_juego_pressed() -> void:
	AudioPlayer.salir()
