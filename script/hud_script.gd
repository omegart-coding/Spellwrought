extends CanvasLayer

var player: Node2D
var hud_icon: String

func _ready() -> void:
	player = get_tree().get_first_node_in_group("player")
	$HitPoints.max_value = player.max_health
	$Mana.max_value = player.max_mana
	$Speed.max_value = player.maxspeed
	$Speed.min_value = player.startspeed

func _process(delta: float) -> void:
	$HitPoints.value = player.current_health
	$Mana.value = player.current_mana
	$Speed.value = player.speed
	if hud_icon != player.selected_spell+"_icon.png":
		hud_icon = player.selected_spell+"_icon.png"
	if $Spell_icon.texture != load("res://sprites/Spell_icons/"+hud_icon):
		$Spell_icon.texture = load("res://sprites/Spell_icons/"+hud_icon)
	
