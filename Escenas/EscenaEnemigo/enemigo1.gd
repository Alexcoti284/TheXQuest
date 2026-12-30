extends Node2D

var nombre: String = "Manto"
var vida_max: int = 50
var vida: int = 50
var ataque: int = 9
var experiencia: int = 60
var curas: int = 1  # Veces que puede curarse en un combate


func preparar(jefe: bool):
	if jefe:
		nombre = "Guardián del Templo"
		vida_max = 240
		ataque = 20
		experiencia = 100
		curas = 2
		$AnimatedSprite2D.scale *= 1.25
		$AnimatedSprite2D.modulate = Color(1.0, 0.55, 0.45)
	else:
		# Crecen mucho menos que el jugador: subir de nivel tiene que notarse
		vida_max += 4 * (PlayerStats.level - 1)
		ataque += PlayerStats.level - 1
		experiencia += 15 * (PlayerStats.level - 1)
	vida = vida_max


func recibir_daño(cantidad: int):
	vida = max(vida - cantidad, 0)
	var tween = create_tween()
	for i in 3:
		tween.tween_property($AnimatedSprite2D, "self_modulate:a", 0.2, 0.06)
		tween.tween_property($AnimatedSprite2D, "self_modulate:a", 1.0, 0.06)


func curar(cantidad: int):
	vida = min(vida + cantidad, vida_max)
	curas -= 1


func animar_ataque():
	var origen = $AnimatedSprite2D.position
	var tween = create_tween()
	tween.tween_property($AnimatedSprite2D, "position", origen + Vector2(0, 60), 0.12)
	tween.tween_property($AnimatedSprite2D, "position", origen, 0.25)
