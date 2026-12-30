extends Control
# Combate por turnos. Cada acción del jugador (atacar u objeto) da paso al turno
# del enemigo; los botones solo están activos mientras le toca al jugador.

const POCION: InvItem = preload("res://inventario/inventario.tres").items[0]
const PROB_CRITICO = 0.1
const PROB_BOTIN = 0.35

# Altura del sprite del jugador en cada animación (los frames miden distinto)
const ALTURA_SPRITE = {"idle": 608, "attack": 585, "runAway": 604, "victory": 566}

@onready var enemigo = $Enemigo1
@onready var sprite = $Jugador/AnimatedSprite2D
@onready var btn_atacar: Button = $Menu/VBoxContainer/btnFight
@onready var btn_objeto: Button = $Menu/VBoxContainer/btnItem
@onready var btn_huir: Button = $Menu/VBoxContainer/btnRun
@onready var inventario = $Inventario
@onready var lista_objetos: VBoxContainer = $Inventario/VBoxContainer
@onready var transicion = $TransicionAnimacion

var jefe: bool = false
var saltar: bool = false  # el jugador ha pulsado para pasar el mensaje o la animación


func _ready():
	jefe = GameState.combate_jefe
	GameState.combate_jefe = false
	enemigo.preparar(jefe)
	AudioPlayer.musica_combate()
	animar("idle")
	actualizar_datos()
	activar_menu(false)
	await fundido("fade_in")
	if jefe:
		await mostrar("¡El Guardián del Templo te cierra el paso!")
	else:
		await mostrar("¡Un enemigo salvaje apareció!")
	turno_jugador()


# --- Turno del jugador ---

func turno_jugador():
	animar("idle")
	activar_menu(true)
	btn_atacar.grab_focus()


func _on_btn_fight_pressed() -> void:
	activar_menu(false)
	animar("attack")
	await espera(0.8)
	var golpe = PlayerStats.damage + randi_range(-3, 3)
	var critico = randf() < PROB_CRITICO
	if critico:
		golpe *= 2
	AudioPlayer.sonido("golpe")
	enemigo.recibir_daño(golpe)
	actualizar_datos()
	await espera(0.4)
	animar("idle")
	await mostrar(("¡Golpe crítico! " if critico else "") + "Has hecho %d de daño" % golpe)
	if enemigo.vida <= 0:
		victoria()
	else:
		turno_enemigo()


func _on_btn_item_pressed() -> void:
	activar_menu(false)
	for hijo in lista_objetos.get_children():
		hijo.queue_free()
	var cantidad = PlayerStats.objetos.get(POCION.name, 0)
	var boton = crear_boton("%s x%d  (+%d vida)" % [POCION.name, cantidad, POCION.curacion], usar_pocion)
	boton.disabled = cantidad <= 0 or PlayerStats.health >= PlayerStats.maxHealth
	var volver = crear_boton("Volver", cerrar_inventario)
	inventario.show()
	(volver if boton.disabled else boton).grab_focus()


func crear_boton(texto: String, accion: Callable) -> Button:
	var boton = Button.new()
	boton.text = texto
	boton.alignment = HORIZONTAL_ALIGNMENT_LEFT
	boton.pressed.connect(accion)
	lista_objetos.add_child(boton)
	return boton


func cerrar_inventario():
	inventario.hide()
	turno_jugador()


func usar_pocion():
	inventario.hide()
	if not PlayerStats.usar_objeto(POCION):
		turno_jugador()
		return
	AudioPlayer.sonido("curar")
	actualizar_datos()
	await mostrar("Has usado %s" % POCION.name)
	turno_enemigo()


func _on_btn_run_pressed() -> void:
	activar_menu(false)
	if jefe:
		await mostrar("¡No puedes huir de este combate!")
		turno_jugador()
		return
	AudioPlayer.sonido("huir")
	animar("runAway")
	await mostrar("Has huido del combate")
	volver_al_mapa()


# --- Turno del enemigo ---

func turno_enemigo():
	var debil = enemigo.vida < enemigo.vida_max * 0.3
	if debil and enemigo.curas > 0 and randf() < 0.4:
		enemigo.curar(20)
		AudioPlayer.sonido("curar")
		actualizar_datos()
		await mostrar("%s se ha curado" % enemigo.nombre)
	elif debil and not jefe and randf() < 0.1:
		enemigo.hide()
		AudioPlayer.sonido("huir")
		await mostrar("%s ha huido" % enemigo.nombre)
		volver_al_mapa()
		return
	else:
		var golpe = enemigo.ataque + randi_range(-3, 3)
		enemigo.animar_ataque()
		await espera(0.15)
		AudioPlayer.sonido("dano")
		PlayerStats.recibir_daño(golpe)
		parpadeo_jugador()
		actualizar_datos()
		await mostrar("%s te hace %d de daño" % [enemigo.nombre, golpe])
		if PlayerStats.health <= 0:
			await fundido("fade_out")
			get_tree().change_scene_to_file("res://Escenas/GameOver.tscn")
			return
	turno_jugador()


# --- Final del combate ---

func victoria():
	enemigo.hide()
	animar("victory")
	var niveles = PlayerStats.add_exp(enemigo.experiencia)
	await mostrar("¡Has ganado! +%d exp" % enemigo.experiencia, 2.0)
	if niveles > 0:
		AudioPlayer.sonido("nivel")
		actualizar_datos()
		await mostrar("¡Subes al nivel %d!" % PlayerStats.level, 2.0)
	if jefe:
		await fundido("fade_out")
		get_tree().change_scene_to_file("res://Escenas/winScreen.tscn")
		return
	if randf() < PROB_BOTIN:
		PlayerStats.add_objeto(POCION.name)
		await mostrar("Has encontrado: %s" % POCION.name)
	volver_al_mapa()


func volver_al_mapa():
	await fundido("fade_out")
	PlayerPosition.volver_al_mapa()


# --- Interfaz ---

func activar_menu(activo: bool):
	for boton in [btn_atacar, btn_objeto, btn_huir]:
		boton.disabled = not activo


func mostrar(texto: String, segundos: float = 1.4):
	$Dialogo/Label.text = texto
	$Dialogo.show()
	await espera(segundos)
	$Dialogo.hide()


func _input(event):
	if event.is_action_pressed("ui_accept"):
		saltar = true
	elif event is InputEventMouseButton and event.pressed and event.button_index == MOUSE_BUTTON_LEFT:
		saltar = true


# Los mensajes y las animaciones se pasan solos, o antes con Espacio, Enter o un clic
func espera(segundos: float):
	saltar = false
	var reloj = get_tree().create_timer(segundos)
	while reloj.time_left > 0 and not saltar:
		await get_tree().process_frame


func fundido(animacion: String):
	transicion.show()
	var animador = transicion.get_node("AnimationPlayer")
	animador.play(animacion)
	await animador.animation_finished
	if animacion == "fade_in":
		transicion.hide()


func animar(animacion: String):
	sprite.position.y = ALTURA_SPRITE[animacion]
	sprite.play(animacion)


func parpadeo_jugador():
	var tween = create_tween()
	for i in 3:
		tween.tween_property(sprite, "modulate:a", 0.2, 0.06)
		tween.tween_property(sprite, "modulate:a", 1.0, 0.06)


func actualizar_datos():
	$DatosEnemigo/Nombre.text = "%s  %d/%d" % [enemigo.nombre, enemigo.vida, enemigo.vida_max]
	$DatosEnemigo/Vida.max_value = enemigo.vida_max
	$DatosEnemigo/Vida.value = enemigo.vida
	$DatosJugador/VBox/Nombre.text = "Nivel %d    Vida %d/%d" % [PlayerStats.level, PlayerStats.health, PlayerStats.maxHealth]
	$DatosJugador/VBox/Vida.max_value = PlayerStats.maxHealth
	$DatosJugador/VBox/Vida.value = PlayerStats.health
	$DatosJugador/VBox/NombreExp.text = "Experiencia %d/%d" % [PlayerStats.experiencia, PlayerStats.requiredExp]
	$DatosJugador/VBox/Exp.max_value = PlayerStats.requiredExp
	$DatosJugador/VBox/Exp.value = PlayerStats.experiencia
