extends Node2D


func _on_teleport_second_left_body_entered(body: Node2D) -> void:
	if body.is_in_group("Player"):
		PlayerPosition.viajar("res://Escenas/forest/Forest2.tscn", Vector2(490, 370), true)


func _on_teleport_first_down_body_entered(body: Node2D) -> void:
	if body.is_in_group("Player"):
		PlayerPosition.viajar("res://Escenas/forest/Forest2.tscn", Vector2(247, 489))


func _on_teleport_end_body_entered(body: Node2D) -> void:
	if body.is_in_group("Player"):
		PlayerPosition.viajar("res://Escenas/forest/Templo.tscn", Vector2(392, 735))
