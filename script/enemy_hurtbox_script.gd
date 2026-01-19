extends Area2D

class_name enemy

var player: Node2D
var parent: Node2D
var particles: Node2D

func _ready() -> void:
	parent = get_parent()
	player = get_tree().get_first_node_in_group("player")
	particles = parent.get_node("Particles")
	

func create_particles():
	parent.get_parent().get_node("enemy_hit_particles").summon_particles(position)

func _on_area_entered(hitbox: Area2D) -> void:
	if !parent.dead:
		if hitbox == player.get_node("SlashSide"):
			parent.current_health -= hitbox.damage
			parent.damage_process("side", player.position)
			parent.taking_damage = true
			particles.emitting = true

		elif hitbox == player.get_node("SlashDown"): 
			parent.current_health -= hitbox.damage
			parent.damage_process("down", player.position)
			parent.taking_damage = true
			particles.emitting = true
			player.pogo(player.jump_velocity)
		
		elif hitbox.is_in_group("spells"):
			print("spellHit")
			parent.damage_process("spell", player.position)
			parent.current_health -= hitbox.spell_damage
			parent.taking_damage = true
