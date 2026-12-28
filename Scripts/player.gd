extends CharacterBody2D

@export var steps_before_encounter: int = 110  # Pasos mínimos antes de un posible encuentro
@export var encounter_chance: float = 0.15  # Probabilidad de encuentro al llegar a esos pasos
@export var speed: float = 100

@onready var animated_sprite = $AnimatedSprite2D

var steps_taken: int = 0


func _ready():
	animated_sprite.play("walk_down")


func _physics_process(_delta):
	var direccion = Input.get_vector("left", "right", "up", "down")
	velocity = direccion * speed
	player_sprite_animation()
	move_and_slide()
	guardar_posicion()
	if direccion != Vector2.ZERO:
		handle_step()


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


func handle_step():
	steps_taken += 1
	if steps_taken < steps_before_encounter:
		return
	steps_taken = 0
	if randf() < encounter_chance:
		trigger_encounter()


func trigger_encounter(jefe: bool = false):
	GameState.combate_jefe = jefe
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
