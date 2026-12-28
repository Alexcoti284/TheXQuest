extends Node2D


func _on_teleport_first_down_body_entered(body: Node2D) -> void:
	if body.is_in_group("Player"):
		PlayerPosition.viajar("res://Escenas/forest/Forest3.tscn", Vector2(350, 21), true)
