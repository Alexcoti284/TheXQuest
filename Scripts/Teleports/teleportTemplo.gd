extends Node2D


func _on_salida_body_entered(body: Node2D) -> void:
	if body.is_in_group("Player"):
		PlayerPosition.viajar("res://Escenas/forest/Forest4.tscn", Vector2(485, 249))


# Al llegar a la puerta del templo empieza el combate final
func _on_puerta_body_entered(body: Node2D) -> void:
	if body.is_in_group("Player"):
		body.trigger_encounter(true)
