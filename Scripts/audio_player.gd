extends AudioStreamPlayer
# Autoload "AudioPlayer": música (bus "Musica") y efectos (bus "SFX").
# También pone sonido a todos los botones y menús del juego, sin tocar cada escena.

const forest_music = preload("res://Assets/Musica/SubaruPlea_ForestTheme.ogg")
const battle_music = preload("res://Assets/Musica/battleMusic.ogg")

const SONIDOS = {
	"golpe": preload("res://Assets/Sonidos/golpe.wav"),
	"dano": preload("res://Assets/Sonidos/dano.wav"),
	"curar": preload("res://Assets/Sonidos/curar.wav"),
	"nivel": preload("res://Assets/Sonidos/nivel.wav"),
	"huir": preload("res://Assets/Sonidos/huir.wav"),
	"mover": preload("res://Assets/Sonidos/mover.wav"),
	"aceptar": preload("res://Assets/Sonidos/aceptar.wav"),
	"volver": preload("res://Assets/Sonidos/volver.wav"),
}

const TECLAS_MENU = ["ui_up", "ui_down", "ui_left", "ui_right", "ui_focus_next", "ui_focus_prev"]

var efectos = AudioStreamPlayer.new()
var interfaz = AudioStreamPlayer.new()  # aparte, para que un botón no corte un golpe


func _enter_tree():
	get_tree().node_added.connect(_poner_sonido)
	get_viewport().gui_focus_changed.connect(_al_cambiar_foco)


func _ready():
	for reproductor in [efectos, interfaz]:
		reproductor.bus = "SFX"
		reproductor.max_polyphony = 4
		add_child(reproductor)
	interfaz.process_mode = Node.PROCESS_MODE_ALWAYS  # suena también en el menú de pausa


# Cada tema está grabado a un volumen distinto: "decibelios" los iguala y los deja suaves
func _play_music(music: AudioStream, decibelios: float):
	volume_db = decibelios
	if stream == music and playing:
		return
	stream = music
	play()


func musica_bosque():
	_play_music(forest_music, -8.0)


func musica_combate():
	_play_music(battle_music, -2.0)


# Los vídeos de la intro no tienen sonido
func musica_intro():
	_play_music(battle_music, 0.0)


func sonido(nombre: String):
	efectos.stream = SONIDOS[nombre]
	efectos.play()


func sonido_menu(nombre: String):
	interfaz.stream = SONIDOS[nombre]
	interfaz.play()


# Cierra el juego dejando que se oiga el botón
func salir():
	await get_tree().create_timer(0.2).timeout
	get_tree().quit()


# --- Sonido de los menús ---

func _poner_sonido(nodo: Node):
	if nodo is BaseButton:
		_conectar(nodo.pressed, sonido_menu.bind("aceptar"))
		_conectar(nodo.mouse_entered, _al_pasar_el_raton.bind(nodo))
	if nodo is OptionButton:
		_conectar(nodo.item_focused, _al_mover.unbind(1))
		_conectar(nodo.get_popup().id_pressed, sonido_menu.bind("aceptar").unbind(1))
	elif nodo is Slider:
		_conectar(nodo.value_changed, _al_mover_barra.bind(nodo).unbind(1))


# Un nodo puede volver a entrar en el árbol: no hay que conectarlo dos veces
func _conectar(origen: Signal, destino: Callable):
	if not origen.is_connected(destino):
		origen.connect(destino)


func _al_mover():
	sonido_menu("mover")


# El foco también cambia solo al abrir un menú: ahí no suena
func _al_cambiar_foco(_control: Control):
	if TECLAS_MENU.any(func(tecla): return Input.is_action_pressed(tecla)):
		_al_mover()


func _al_pasar_el_raton(boton: BaseButton):
	if not boton.disabled:
		_al_mover()


# Al abrir Opciones las barras se colocan solas: solo suena si las mueve el jugador
func _al_mover_barra(barra: Slider):
	if barra.is_visible_in_tree() and (barra.has_focus() or Input.is_mouse_button_pressed(MOUSE_BUTTON_LEFT)):
		_al_mover()
