class_name HitBox
extends Area2D
var damage = 0
var parent: Node2D
var direction = 0

func _ready() -> void:
	parent = get_parent()
	damage = parent.basic_damage
	$Sprite2D.visible = false



func _process(delta: float) -> void:
	if direction != parent.saved_direction:
		$Sprite2D.position.x *= -1
		$Sprite2D.scale.x *= -1
		$CollisionShape2D.position.x *= -1
		direction = parent.saved_direction




func _on_area_entered(target: Area2D) -> void:
	if target.get_parent().is_in_group("enemies"):
		if !target.get_parent().dead:
			parent.regain_mana()
			
