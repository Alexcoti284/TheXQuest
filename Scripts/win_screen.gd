extends Control


func _ready() -> void:
	AudioPlayer.stop()
	$music_end.play()
	$AnimatedSprite2D.play()


func _unhandled_input(event):
	if event.is_action_pressed("ui_accept") or event.is_action_pressed("ui_cancel"):
		AudioPlayer.sonido_menu("aceptar")
		get_tree().change_scene_to_file("res://Escenas/Menu/MenuInicio.tscn")
