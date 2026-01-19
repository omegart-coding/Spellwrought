extends Area2D

var player: Node2D
var direction: Vector2
const spell_max_speed = 60
var spell_speed = 6
var spell_damage = 0
var existance: bool
const lifetime = 3



func _ready() -> void:
	add_to_group("spells")
	player = get_tree().get_first_node_in_group("player")
	direction.x = player.saved_direction
	spell_damage = player.spell_damage["power_slash"]
	existance = true
	position = player.position
	$Sprite2D.visible = true
	count_down()

func count_down():
	await get_tree().create_timer(lifetime).timeout
	if existance:
		get_tree().queue_delete(get_node("."))

func _process(delta: float) -> void:
	if existance:
		position.x += spell_speed * round(direction.x)
		if spell_speed < spell_max_speed:
			spell_speed += 3

func _on_area_entered(area: Area2D) -> void:
	get_tree().queue_delete(get_node("."))
