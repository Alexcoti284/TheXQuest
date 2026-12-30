extends Node
# Autoload "PlayerPosition": dónde está el jugador y cómo viaja entre mapas.

const MAPA_INICIAL = "res://Escenas/forest/Test.tscn"
const POSICION_INICIAL = Vector2(254, 240)

# Distancia que se recorre entre un combate y el siguiente (un mapa mide unos 500)
const ENCUENTRO_MIN = 1800.0
const ENCUENTRO_MAX = 3400.0

# Mapas en los que se puede jugar (y guardar), con el nombre que ve el jugador
const MAPAS = {
	"res://Escenas/forest/Test.tscn": "Entrada Bosque",
	"res://Escenas/forest/Forest1.tscn": "Bosque Oeste",
	"res://Escenas/forest/Forest2.tscn": "Bosque Central",
	"res://Escenas/forest/Forest3.tscn": "Bosque Norte",
	"res://Escenas/forest/Forest4.tscn": "Bosque Profundo",
	"res://Escenas/forest/TreeHouse.tscn": "Casa del Árbol",
	"res://Escenas/forest/Templo.tscn": "Templo",
}

var currentScene: String = MAPA_INICIAL
var player_position: Vector2 = POSICION_INICIAL
var nivel_alto: bool = false  # true si el jugador camina por la parte elevada del mapa
var viajando: bool = false  # cambiando de mapa: no hay que pisar la posición de destino
var distancia_encuentro: float = ENCUENTRO_MAX  # lo que falta para el próximo combate


func nueva_partida():
	currentScene = MAPA_INICIAL
	player_position = POSICION_INICIAL
	nivel_alto = false
	sortear_encuentro()


func sortear_encuentro():
	distancia_encuentro = randf_range(ENCUENTRO_MIN, ENCUENTRO_MAX)


# Cambia de mapa y coloca al jugador en "posicion"
func viajar(escena: String, posicion: Vector2, alto: bool = false):
	currentScene = escena
	player_position = posicion
	nivel_alto = alto
	viajando = true
	get_tree().change_scene_to_file.call_deferred(escena)


# Vuelve al mapa en el que estaba el jugador (después de un combate o al cargar)
func volver_al_mapa():
	get_tree().change_scene_to_file.call_deferred(currentScene)


func nombre_mapa(escena: String = currentScene) -> String:
	return MAPAS.get(escena, "???")
