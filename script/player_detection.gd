extends Area2D

var player: Node2D

func _ready() -> void:
	player = get_tree().get_first_node_in_group("player")

func _on_body_entered(entity: Node2D) -> void:
	if entity == player:
		print("Player entered")
		get_parent().chasing_player = true


func _on_body_exited(entity: Node2D) -> void:
	if entity == player and get_parent().chasing_player:
		get_parent().chasing_player = false
		print("Player exited")
