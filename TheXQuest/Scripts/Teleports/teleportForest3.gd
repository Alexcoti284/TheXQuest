extends Node2D


func _on_teleport_first_up_body_entered(body: Node2D) -> void:
	if body.is_in_group("Player"):
		PlayerPosition.viajar("res://Escenas/forest/Forest2.tscn", Vector2(246, 487))


func _on_teleport_second_up_body_entered(body: Node2D) -> void:
	if body.is_in_group("Player"):
		PlayerPosition.viajar("res://Escenas/forest/TreeHouse.tscn", Vector2(128, 486))


func _on_teleport_second_right_body_entered(body: Node2D) -> void:
	if body.is_in_group("Player"):
		PlayerPosition.viajar("res://Escenas/forest/Forest2.tscn", Vector2(409, 488), true)


func _on_teleport_first_right_body_entered(body: Node2D) -> void:
	if body.is_in_group("Player"):
		PlayerPosition.viajar("res://Escenas/forest/Forest1.tscn", Vector2(26, 249))


func _on_teleport_second_down_body_entered(body: Node2D) -> void:
	if body.is_in_group("Player"):
		PlayerPosition.viajar("res://Escenas/forest/Forest2.tscn", Vector2(440, 25))


func _on_teleport_first_down_body_entered(body: Node2D) -> void:
	if body.is_in_group("Player"):
		PlayerPosition.viajar("res://Escenas/forest/Forest1.tscn", Vector2(295, 25))
