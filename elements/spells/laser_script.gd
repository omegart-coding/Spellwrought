extends Area2D

var player: Node2D
var direction: Vector2
const spell_speed = 200
var spell_damage = 0
var existance: bool
const lifetime = 0.1


func _ready() -> void:
	add_to_group("spells")
	player = get_tree().get_first_node_in_group("player")
	direction.x = player.saved_direction
	spell_damage = player.spell_damage["laser"]
	existance = true
	position = player.position
	count_down()



func count_down():
	await get_tree().create_timer(lifetime).timeout
	if existance:
		get_tree().queue_delete(get_node("."))

func _process(delta: float) -> void:
	if existance:
		position.x += spell_speed * round(direction.x)
		$Particles.emitting = true
	else:
		$Particles.emitting = false
		get_tree().queue_delete(get_node("."))
