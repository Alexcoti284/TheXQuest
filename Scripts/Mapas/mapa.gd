extends Node2D
# Script común de todos los mapas: coloca al jugador, la música, el HUD y la pausa.

const HUD = preload("res://Escenas/Hud.tscn")

@onready var pause_menu = $Player/CanvasLayer/MenuPausa
@onready var sceneTransitionAnimation = $TransicionAnimacion/AnimationPlayer
@onready var MainTrans = $TransicionAnimacion

var hud


func _ready():
	PlayerPosition.viajando = false
	PlayerPosition.currentScene = scene_file_path
	$Player.position = PlayerPosition.player_position
	$Player.poner_nivel(PlayerPosition.nivel_alto)
	$Player/Camera2D.reset_smoothing()
	AudioPlayer.musica_bosque()

	hud = HUD.instantiate()
	add_child(hud)
	if Partidas.recien_creada:
		Partidas.recien_creada = false
		hud.aviso("Mantén Shift para correr", 4.0)

	MainTrans.show()
	sceneTransitionAnimation.play("fade_in")
	await sceneTransitionAnimation.animation_finished
	MainTrans.hide()


func _unhandled_input(event):
	if event.is_action_pressed("pause"):
		get_viewport().set_input_as_handled()
		AudioPlayer.sonido_menu("aceptar")
		pauseMenu()
	elif event.is_action_pressed("save"):
		guardar()
	elif event.is_action_pressed("load"):
		if not Partidas.cargar():
			hud.aviso("No hay partida guardada")


func pauseMenu():
	var pausar = not get_tree().paused
	get_tree().paused = pausar
	pause_menu.visible = pausar
	if pausar:
		pause_menu.abrir()


func guardar() -> bool:
	$Player.guardar_posicion()
	var ok = Partidas.guardar()
	if not get_tree().paused:
		hud.aviso("Partida guardada" if ok else "Error al guardar")
	return ok
