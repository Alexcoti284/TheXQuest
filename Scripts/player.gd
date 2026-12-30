extends CharacterBody2D

@export var speed: float = 100
@export var run_multiplier: float = 2.25  # Velocidad al mantener Shift

@onready var animated_sprite = $AnimatedSprite2D


func _ready():
	animated_sprite.play("walk_down")


func _physics_process(_delta):
	var direccion = Input.get_vector("left", "right", "up", "down")
	var corriendo = Input.is_action_pressed("run")
	var ritmo = run_multiplier if corriendo else 1.0
	if corriendo and direccion != Vector2.ZERO:
		Partidas.ha_corrido = true
	velocity = direccion * speed * ritmo
	animated_sprite.speed_scale = ritmo
	player_sprite_animation()
	var antes = position
	move_and_slide()
	guardar_posicion()
	avanzar(position.distance_to(antes))


# El jugador camina por el nivel bajo (colisión 1) o por el alto (colisión 2)
func poner_nivel(alto: bool):
	set_collision_mask_value(1, not alto)
	set_collision_mask_value(2, alto)
	z_index = 1 if alto else 0


func guardar_posicion():
	if PlayerPosition.viajando:
		return
	PlayerPosition.player_position = position
	PlayerPosition.nivel_alto = get_collision_mask_value(2)


# Los encuentros dependen de la distancia recorrida: correr no hace que salgan más
func avanzar(distancia: float):
	if PlayerPosition.viajando:
		return
	PlayerPosition.distancia_encuentro -= distancia
	if PlayerPosition.distancia_encuentro <= 0:
		trigger_encounter()


func trigger_encounter(jefe: bool = false):
	GameState.combate_jefe = jefe
	PlayerPosition.sortear_encuentro()
	set_physics_process(false)
	get_tree().change_scene_to_file.call_deferred("res://Escenas/combate.tscn")


func player_sprite_animation():
	if Input.is_action_pressed("down"):
		animated_sprite.play("walk_down")
	elif Input.is_action_pressed("up"):
		animated_sprite.play("walk_up")
	elif Input.is_action_pressed("left"):
		animated_sprite.play("walk_left")
	elif Input.is_action_pressed("right"):
		animated_sprite.play("walk_right")
	else:
		animated_sprite.stop()
		animated_sprite.frame = 1
