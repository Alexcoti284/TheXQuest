extends Control
# Menú principal con 3 ranuras de partida.

@onready var start_game_button: Button = $%Iniciar
@onready var options_menu: Control = $%OptionsMenu
@onready var content: Control = $%Content
@onready var ranuras: Control = $ContainerNum
@onready var info: Control = $ContainerInfoPlayer
@onready var label_nivel: Label = $ContainerInfoPlayer/InformacionPlayer/LvlActual
@onready var label_mapa: Label = $ContainerInfoPlayer/InformacionPlayer/MapaActual
@onready var label_vida: Label = $ContainerInfoPlayer/InformacionPlayer/Vida
@onready var retrato: Sprite2D = $ContainerInfoPlayer/ImagenPortait
@onready var btn_borrar: Button = $ContainerInfoPlayer/InformacionPlayer/Borrar


func _ready():
	AudioPlayer.stop()
	$Content/Salir.visible = not OS.has_feature("web")
	for n in range(1, Partidas.RANURAS + 1):
		var boton: Button = ranuras.get_node("Num%d" % n)
		boton.pressed.connect(elegir_ranura.bind(n))
	elegir_ranura(Partidas.ranura)
	start_game_button.grab_focus()


func elegir_ranura(n: int):
	Partidas.ranura = n
	ranuras.get_node("Num%d" % n).button_pressed = true
	var datos = Partidas.leer(n)
	var ocupada = not datos.is_empty()
	start_game_button.text = " Continuar " if ocupada else " Empezar "
	retrato.visible = ocupada
	label_nivel.visible = ocupada
	label_vida.visible = ocupada
	btn_borrar.visible = ocupada
	btn_borrar.text = "Borrar"
	if ocupada:
		var jugador = datos["jugador"]
		label_nivel.text = "Nivel %d" % jugador.get("nivel", 1)
		label_vida.text = "Vida %d/%d" % [jugador.get("vida", 0), jugador.get("vida_max", 0)]
		label_mapa.text = PlayerPosition.nombre_mapa(datos["mapa"])
	else:
		label_mapa.text = "Partida vacía"


func _on_start_game_button_pressed():
	if not Partidas.cargar(Partidas.ranura):
		Partidas.nueva(Partidas.ranura)


# Hay que pulsarlo dos veces para borrar la partida
func _on_borrar_pressed():
	if btn_borrar.text == "Borrar":
		btn_borrar.text = "¿Seguro?"
		return
	Partidas.borrar(Partidas.ranura)
	elegir_ranura(Partidas.ranura)
	start_game_button.grab_focus()


func open_options():
	options_menu.show()
	content.hide()
	ranuras.hide()
	info.hide()
	options_menu.on_open()


func close_options():
	options_menu.hide()
	content.show()
	ranuras.show()
	info.show()
	start_game_button.grab_focus()


func quit():
	get_tree().quit()
