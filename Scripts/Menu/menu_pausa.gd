extends Control

@onready var content: VBoxContainer = $%Container
@onready var options_menu: Control = $%OptionsMenu
@onready var resume_game_button: Button = $%ResumeGame
@onready var save_button: Button = $%Guardar


func abrir():
	$Container/MarginContainer3/Nada/QuitButton.visible = not OS.has_feature("web")
	options_menu.hide()
	content.show()
	save_button.text = "Guardar"
	resume_game_button.grab_focus()


func _unhandled_input(event):
	if is_visible_in_tree() and event.is_action_pressed("pause"):
		get_viewport().set_input_as_handled()
		AudioPlayer.sonido_menu("volver")
		get_tree().current_scene.pauseMenu()


func _on_resume_game_button_pressed():
	get_tree().current_scene.pauseMenu()


func _on_save_button_pressed():
	save_button.text = "Guardado" if get_tree().current_scene.guardar() else "Error al guardar"


func _on_options_button_pressed():
	content.hide()
	options_menu.show()
	options_menu.on_open()


func _on_options_menu_close():
	options_menu.hide()
	content.show()
	resume_game_button.grab_focus()


func _on_back_to_menu_button_pressed():
	get_tree().paused = false
	get_tree().change_scene_to_file("res://Escenas/Menu/MenuInicio.tscn")


func _on_quit_button_pressed():
	AudioPlayer.salir()
