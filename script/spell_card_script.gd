extends Area2D

var location
var spell_name = ""
var description_list = ({
	"fireball": " Lauches a burning orb which explodes on impact",
	"bomb": "Hurls a magical orb up in the air that explodes on impact",
	"shield": "Generates a magical pulse that knocks enemies away from you, and makes you temporaraly invulnerable",
	"laser": "Shoots a fast beam that pierces through enemies",
	"power_slash": "Launches a powerful ranged attack that accelerates until impact"
})

func _ready() -> void:
	position = location
	$title.text = spell_name
	$description.text = description_list[spell_name]
	$icon.texture = load("res://sprites/Spell_icons/"+spell_name+"_icon.png")
