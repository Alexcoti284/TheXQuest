extends Area2D


func _on_body_entered(body: Node2D) -> void:
	if body.is_in_group("Player"):
		PlayerPosition.viajar("res://Escenas/forest/Forest1.tscn", Vector2(216, 486))
