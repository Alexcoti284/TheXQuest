extends Node2D


func _on_teleport_second_right_body_entered(body: Node2D) -> void:
	if body.is_in_group("Player"):
		PlayerPosition.viajar("res://Escenas/forest/Forest2.tscn", Vector2(20, 425), true)


func _on_teleport_second_up_body_entered(body: Node2D) -> void:
	if body.is_in_group("Player"):
		body.position = Vector2(376, 479)


func _on_teleport_first_up_body_entered(body: Node2D) -> void:
	if body.is_in_group("Player"):
		PlayerPosition.viajar("res://Escenas/forest/Forest3.tscn", Vector2(328, 484))


func _on_teleport_first_left_body_entered(body: Node2D) -> void:
	if body.is_in_group("Player"):
		PlayerPosition.viajar("res://Escenas/forest/Forest3.tscn", Vector2(491, 200))


func _on_teleport_first_down_body_entered(body: Node2D) -> void:
	if body.is_in_group("Player"):
		PlayerPosition.viajar("res://Escenas/forest/Test.tscn", Vector2(33, 367))


func _on_teleport_second_down_body_entered(body: Node2D) -> void:
	if body.is_in_group("Player"):
		body.position = Vector2(438, 23)


func _on_teleport_first_right_body_entered(body: Node2D) -> void:
	if body.is_in_group("Player"):
		PlayerPosition.viajar("res://Escenas/forest/Forest2.tscn", Vector2(21, 296))
