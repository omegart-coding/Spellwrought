extends Area2D

var player: Node2D
var direction: Vector2
const spell_speed = 40
var spell_damage = 0
var existance: bool
const lifetime = 3


func _ready() -> void:
	add_to_group("spells")
	player = get_tree().get_first_node_in_group("player")
	direction.x = player.saved_direction
	$AnimatedSprite2D.scale.x *= direction.x
	spell_damage = player.spell_damage["fireball_base"]
	existance = true
	$ExplosionRadius/CollisionShape2D.disabled = true
	position = player.position
	$Particles.emitting = false
	$AnimatedSprite2D.visible = true
	$CollisionShape2D.disabled = false
	count_down()



func count_down():
	await get_tree().create_timer(lifetime).timeout
	if existance:
		get_tree().queue_delete(get_node("."))

func _process(delta: float) -> void:
	if existance:
		position.x += spell_speed * round(direction.x)
	else:
		explode()

func explode():
	await get_tree().create_timer(0.1).timeout
	$Particles.emitting = true
	spell_damage = player.spell_damage["fireball_linger"]
	$ExplosionRadius/CollisionShape2D.disabled = false
	$CollisionShape2D.disabled = true
	$AnimatedSprite2D.visible = false
	await get_tree().create_timer(0.2).timeout
	get_tree().queue_delete(get_node("."))

func _on_area_entered(area: Area2D) -> void:
	existance = false
