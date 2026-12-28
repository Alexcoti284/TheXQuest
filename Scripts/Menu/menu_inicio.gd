extends Control
# Menú principal con 3 ranuras de partida.

@onready var start_game_button: Button = $%Iniciar
@onready var options_menu: Control = $%OptionsMenu
@onready var content: Control = $%Content
@onready var ranuras: Control = $Ranuras


func _ready():
	AudioPlayer.musica_bosque()
	$Content/Salir.visible = not OS.has_feature("web")
	for n in range(1, Partidas.RANURAS + 1):
		var ranura = ranuras.get_node("Ranura%d" % n)
		ranura.mostrar(n)
		ranura.pressed.connect(elegir_ranura.bind(n))
		ranura.borrada.connect(_on_ranura_borrada)
	elegir_ranura(Partidas.ranura)
	start_game_button.grab_focus()


func elegir_ranura(n: int):
	Partidas.ranura = n
	ranuras.get_node("Ranura%d" % n).button_pressed = true
	start_game_button.text = " Continuar " if Partidas.existe(n) else " Empezar "


func _on_start_game_button_pressed():
	if not Partidas.cargar(Partidas.ranura):
		Partidas.nueva(Partidas.ranura)


func _on_ranura_borrada():
	elegir_ranura(Partidas.ranura)
	start_game_button.grab_focus()


func open_options():
	options_menu.show()
	content.hide()
	ranuras.hide()
	options_menu.on_open()


func close_options():
	options_menu.hide()
	content.show()
	ranuras.show()
	start_game_button.grab_focus()


func quit():
	AudioPlayer.salir()
