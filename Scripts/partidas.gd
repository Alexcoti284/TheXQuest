extends Node
# Autoload "Partidas": guarda y carga la partida en 3 ranuras (user://partida_N.json).

const RANURAS = 3

var ranura: int = 1  # ranura con la que se está jugando
var recien_creada: bool = false  # para enseñar la ayuda al empezar una partida nueva


func _ruta(n: int) -> String:
	return "user://partida_%d.json" % n


# Datos guardados en una ranura, o un diccionario vacío si no hay partida válida
func leer(n: int) -> Dictionary:
	if not FileAccess.file_exists(_ruta(n)):
		return {}
	var json = JSON.new()
	if json.parse(FileAccess.get_file_as_string(_ruta(n))) != OK:
		return {}
	var datos = json.data
	if not datos is Dictionary or not datos.get("jugador") is Dictionary:
		return {}
	if not PlayerPosition.MAPAS.has(datos.get("mapa")):
		return {}
	return datos


func existe(n: int) -> bool:
	return not leer(n).is_empty()


func guardar() -> bool:
	var archivo = FileAccess.open(_ruta(ranura), FileAccess.WRITE)
	if archivo == null:
		push_error("No se ha podido guardar la partida: %s" % error_string(FileAccess.get_open_error()))
		return false
	archivo.store_string(JSON.stringify({
		"mapa": PlayerPosition.currentScene,
		"x": PlayerPosition.player_position.x,
		"y": PlayerPosition.player_position.y,
		"nivel_alto": PlayerPosition.nivel_alto,
		"jugador": PlayerStats.to_dict(),
	}, "\t"))
	return true


# Carga una ranura y entra en el mapa. Devuelve false si está vacía.
func cargar(n: int = ranura) -> bool:
	var datos = leer(n)
	if datos.is_empty():
		return false
	ranura = n
	PlayerStats.from_dict(datos["jugador"])
	PlayerPosition.sortear_encuentro()
	var posicion = Vector2(float(datos.get("x", 0)), float(datos.get("y", 0)))
	PlayerPosition.viajar(datos["mapa"], posicion, datos.get("nivel_alto", false) == true)
	return true


func nueva(n: int):
	ranura = n
	PlayerStats.nueva_partida()
	PlayerPosition.nueva_partida()
	guardar()
	recien_creada = true
	PlayerPosition.volver_al_mapa()


func borrar(n: int):
	if FileAccess.file_exists(_ruta(n)):
		# El navegador solo guarda los cambios al cerrar un archivo escrito: sin
		# vaciarlo antes, la partida borrada volvería a salir al recargar la página
		FileAccess.open(_ruta(n), FileAccess.WRITE).close()
		DirAccess.remove_absolute(_ruta(n))
