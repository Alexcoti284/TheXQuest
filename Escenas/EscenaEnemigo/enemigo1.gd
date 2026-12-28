extends Node2D

var nombre: String = "Manto"
var vida_max: int = 60
var vida: int = 60
var ataque: int = 10
var experiencia: int = 25
var curas: int = 1  # Veces que puede curarse en un combate


func preparar(jefe: bool):
	if jefe:
		nombre = "Guardián del Templo"
		vida_max = 240
		ataque = 22
		experiencia = 100
		curas = 2
		$AnimatedSprite2D.scale *= 1.25
		$AnimatedSprite2D.modulate = Color(1.0, 0.55, 0.45)
	else:
		# Los enemigos se hacen algo más fuertes a la vez que el jugador
		vida_max += 10 * (PlayerStats.level - 1)
		ataque += 2 * (PlayerStats.level - 1)
		experiencia += 5 * (PlayerStats.level - 1)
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
