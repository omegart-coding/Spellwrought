extends Area2D

var player: Node2D
var direction: Vector2
const spell_speed = 20
var spell_damage = 0
var existance: bool
const lifetime = 3
var start_velocity: Vector2
var velocity_y: int


func _ready() -> void:
	add_to_group("spells")
	player = get_tree().get_first_node_in_group("player")
	direction.x = player.saved_direction
	spell_damage = player.spell_damage["bomb_base"]
	existance = true
	$Explosion/CollisionShape2D.disabled = true
	position = player.position
	$Particles.emitting = false
	$Sprite2D.visible = true
	$CollisionShape2D.disabled = false
	velocity_y = 30
	count_down()

func count_down():
	await get_tree().create_timer(lifetime).timeout
	if existance:
		get_tree().queue_delete(get_node("."))

func _process(delta: float) -> void:
	if existance:
		position.x += spell_speed * round(direction.x) 
		position.y += get_gravity() * delta - velocity_y
		velocity_y -= 1
	else:
		explode()

func explode():
	await get_tree().create_timer(0.1).timeout
	$Particles.emitting = true
	spell_damage = player.spell_damage["bomb_linger"]
	$Explosion/CollisionShape2D.disabled = false
	$CollisionShape2D.disabled = true
	$Sprite2D.visible = false
	await get_tree().create_timer(0.2).timeout
	get_tree().queue_delete(get_node("."))

func _on_area_entered(area: Area2D) -> void:
	existance = false
