extends CharacterBody2D

class_name BasicEnemyChangeNameOwO

const max_health = 30
var current_health = max_health
const damage = 4
const speed = 150

var dead:bool = false
var dir: Vector2
var chasing_player: bool = false
var taking_damage: bool
var knockback_force = -750

var player: Node2D
var player_in_area: bool = false

func _ready() -> void:
	player = get_tree().get_first_node_in_group("player")
	add_to_group("enemies")
	taking_damage = false
	$Particles.emitting = false

func damage_process(dmg_origin: String, spell_loc: Vector2):
	if dmg_origin == "side":
		var knockback_dir = position.direction_to(player.position) * knockback_force
		velocity.x = knockback_dir.x - ((player.speed-400) * position.direction_to(player.position).x)
	elif dmg_origin == "up":
		var knockback_dir = position.direction_to(player.position) * knockback_force
		velocity.x = knockback_dir.x
		velocity.y = knockback_dir.y
	elif dmg_origin == "down":
		var knockback_dir = position.direction_to(player.position) * knockback_force
		if !is_on_floor():
			velocity.y = knockback_dir.y
		velocity.x = knockback_dir.x
	elif dmg_origin == "spell":
		var knockback_dir = position.direction_to(spell_loc) * knockback_force
		velocity.x = knockback_dir.x
	await get_tree().create_timer(0.1).timeout
	taking_damage = false
	$Particles.emitting = false


func _process(delta: float) -> void:
	if not is_on_floor():
		velocity.y += get_gravity().y * delta
		velocity.x = 0
	if current_health <= 0:
		dead = true
	move(delta)
	move_and_slide()


func move(delta):
	if !dead:
		if !taking_damage:
			if !chasing_player:
				velocity += dir * speed * delta
			elif chasing_player:

				var dir_to_player = position.direction_to(player.position) * speed
				velocity.x = dir_to_player.x
				dir.x = abs(velocity.x) / velocity.x


	else:
		velocity.x = 0
		await get_tree().create_timer(0.1).timeout
		if $Particles.emitting:
			$Particles.emitting = false
		print("death")
		get_tree().queue_delete(get_node("."))
		

func _on_direction_timer_timeout():
	$DirectionTimer.wait_time = choose([1.0,1.5,2.0])
	if !chasing_player:
		dir = choose([Vector2.RIGHT, Vector2.LEFT])
		velocity.x = 0

func choose(array):
	array.shuffle()
	return array.front()
