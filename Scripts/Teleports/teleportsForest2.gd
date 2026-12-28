extends Node2D


func _on_teleport_first_up_body_entered(body: Node2D) -> void:
	if body.is_in_group("Player"):
		PlayerPosition.viajar("res://Escenas/forest/Forest4.tscn", Vector2(311, 982))


func _on_teleport_second_up_body_entered(body: Node2D) -> void:
	if body.is_in_group("Player"):
		PlayerPosition.viajar("res://Escenas/forest/Forest3.tscn", Vector2(438, 486), true)


func _on_teleport_first_down_body_entered(body: Node2D) -> void:
	if body.is_in_group("Player"):
		PlayerPosition.viajar("res://Escenas/forest/Forest3.tscn", Vector2(232, 32))


func _on_teleport_second_down_body_entered(body: Node2D) -> void:
	if body.is_in_group("Player"):
		PlayerPosition.viajar("res://Escenas/forest/Forest3.tscn", Vector2(481, 88), true)


func _on_teleport_second_right_body_entered(body: Node2D) -> void:
	if body.is_in_group("Player"):
		PlayerPosition.viajar("res://Escenas/forest/Forest4.tscn", Vector2(23, 379), true)


func _on_teleport_second_left_body_entered(body: Node2D) -> void:
	if body.is_in_group("Player"):
		PlayerPosition.viajar("res://Escenas/forest/Forest1.tscn", Vector2(489, 400), true)


func _on_teleport_first_left_body_entered(body: Node2D) -> void:
	if body.is_in_group("Player"):
		PlayerPosition.viajar("res://Escenas/forest/Forest1.tscn", Vector2(489, 243))
