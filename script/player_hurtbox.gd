extends Area2D

var player: Node2D
const knockback_force = 3
const iframes = 0.45


func _ready() -> void:
	player = get_parent()
	player.can_be_hit = true


func regain_vincibility():
	player.can_be_hit = false
	player.modulate.a = 0.7
	await get_tree().create_timer(iframes).timeout
	player.can_be_hit = true
	player.modulate.a = 1

func player_is_hit_function(hitbox):
	regain_vincibility()
	player.is_hit = true
	player.current_health -= hitbox.damage
	var knockback_dir = (player.position.direction_to(hitbox.position).x - player.position.distance_to(hitbox.position) * knockback_force)
	if player.position.direction_to(hitbox.position).x > 0:
		player.velocity.x = knockback_dir
	else:
		player.velocity.x = -knockback_dir
	player.velocity.y = -knockback_force * 100


func _on_body_entered(hitbox: Node2D) -> void:
	if hitbox.is_in_group("enemies") and !hitbox.dead and player.can_be_hit:
		player_is_hit_function(hitbox)
