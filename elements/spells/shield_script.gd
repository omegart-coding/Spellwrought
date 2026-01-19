extends Area2D
var player: Node2D

var spell_damage = 0
const spell_duration = 0.4


func _ready() -> void:
	add_to_group("spells")
	player = get_tree().get_first_node_in_group("player")
	spell_damage = player.spell_damage["shield"]
	position = player.position
	scale = player.scale * 10
	player.can_be_hit = false
	await get_tree().create_timer(spell_duration).timeout
	player.can_be_hit = true
	get_tree().queue_delete(get_node("."))

func _process(delta: float) -> void:
	if scale < player.scale * 30:
		scale += Vector2(2,2)
	position = player.position
