extends Node
# Autoload "PlayerStats": vida, nivel, experiencia y objetos del jugador.

const INVENTARIO_INICIAL: Inv = preload("res://inventario/inventario.tres")

var maxHealth: int
var health: int
var damage: int
var level: int
var experiencia: int
var requiredExp: int
var objetos: Dictionary = {}  # nombre del objeto -> cantidad


func _ready():
	nueva_partida()


func nueva_partida():
	maxHealth = 100
	health = maxHealth
	damage = 15
	level = 1
	experiencia = 0
	requiredExp = 50
	objetos.clear()
	for item in INVENTARIO_INICIAL.items:
		objetos[item.name] = item.cantidad


func recibir_daño(cantidad: int):
	health = max(health - cantidad, 0)


func curar(cantidad: int):
	health = min(health + cantidad, maxHealth)


# Suma experiencia y devuelve cuántos niveles se han subido
func add_exp(cantidad: int) -> int:
	var niveles = 0
	experiencia += cantidad
	while experiencia >= requiredExp:
		experiencia -= requiredExp
		requiredExp = int(requiredExp * 1.4)
		level += 1
		maxHealth += 20
		damage += 4
		health = maxHealth
		niveles += 1
	return niveles


func add_objeto(nombre: String, cantidad: int = 1):
	objetos[nombre] = objetos.get(nombre, 0) + cantidad


# Gasta una unidad del objeto y aplica su efecto. Devuelve false si no quedan.
func usar_objeto(item: InvItem) -> bool:
	if objetos.get(item.name, 0) <= 0:
		return false
	objetos[item.name] -= 1
	curar(item.curacion)
	return true


func to_dict() -> Dictionary:
	return {
		"vida_max": maxHealth,
		"vida": health,
		"dano": damage,
		"nivel": level,
		"exp": experiencia,
		"exp_necesaria": requiredExp,
		"objetos": objetos.duplicate(),
	}


func from_dict(datos: Dictionary):
	nueva_partida()
	maxHealth = int(datos.get("vida_max", maxHealth))
	health = clampi(int(datos.get("vida", maxHealth)), 1, maxHealth)
	damage = int(datos.get("dano", damage))
	level = int(datos.get("nivel", level))
	experiencia = int(datos.get("exp", experiencia))
	requiredExp = maxi(int(datos.get("exp_necesaria", requiredExp)), 1)
	var guardados = datos.get("objetos", {})
	if guardados is Dictionary:
		for nombre in guardados:
			objetos[nombre] = int(guardados[nombre])
