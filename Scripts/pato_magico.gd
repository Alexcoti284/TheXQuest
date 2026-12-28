extends Area2D
# Cura al jugador y guarda la partida.

var can_interact = false


func _on_body_entered(body: Node2D) -> void:
	if body.is_in_group("Player"):
		$Label.text = "[E] Curar y guardar"
		$Label.visible = true
		can_interact = true


func _on_body_exited(body: Node2D) -> void:
	if body.is_in_group("Player"):
		$Label.visible = false
		can_interact = false


func _unhandled_input(event):
	if can_interact and event.is_action_pressed("interact"):
		PlayerStats.health = PlayerStats.maxHealth
		AudioPlayer.sonido("curar")
		get_tree().current_scene.guardar()
