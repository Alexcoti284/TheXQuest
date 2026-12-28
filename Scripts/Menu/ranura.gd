extends Button
# Ranura del menú principal: enseña lo que hay guardado en ella y permite borrarlo.

signal borrada

var numero: int = 1

@onready var datos: Control = $Datos
@onready var vacia: Label = $Vacia
@onready var label_mapa: Label = $Datos/Mapa
@onready var label_nivel: Label = $Datos/Nivel
@onready var label_vida: Label = $Datos/Vida
@onready var btn_borrar: Button = $Datos/Borrar


func mostrar(n: int):
	numero = n
	text = str(n)
	var partida = Partidas.leer(n)
	datos.visible = not partida.is_empty()
	vacia.visible = partida.is_empty()
	if partida.is_empty():
		return
	var jugador = partida["jugador"]
	label_mapa.text = PlayerPosition.nombre_mapa(partida["mapa"])
	label_nivel.text = "Nivel %d" % jugador.get("nivel", 1)
	label_vida.text = "Vida %d/%d" % [jugador.get("vida", 0), jugador.get("vida_max", 0)]


# Hay que pulsarlo dos veces para borrar la partida
func _on_borrar_pressed():
	if btn_borrar.text == "Borrar":
		btn_borrar.text = "¿Seguro?"
		return
	Partidas.borrar(numero)
	mostrar(numero)
	borrada.emit()


func _on_borrar_focus_exited():
	btn_borrar.text = "Borrar"
