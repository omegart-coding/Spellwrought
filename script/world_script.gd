extends Node2D

var level = 0
var level_points = 0
var can_spawn: bool = true
const enemies_that_can_spawn = ({
	"BasicEnemy" = 1
})

var player: Node2D

func _ready() -> void:
	player = get_tree().get_first_node_in_group("player")

func spawn_enemy():
	$enemyWorld.add_child(preload("res://elements/Enemies/basic_enemy.tscn").instantiate())

func next_level():
	print(level)
	level += 1
	can_spawn = true

func start_level(current_val):
	can_spawn = false
	for i in range(current_val):
		spawn_enemy()
		await get_tree().create_timer(0.5).timeout
	

func select_spell():
	var spell_list = ["fireball", "bomb", "laser", "power_slash", "shield"]
	var spell_card_list = []
	for i in range(3):
		spell_list.shuffle()
		var random_spell = spell_list.front()
		spell_list.pop_front()
		var card = preload("res://elements/SpellCard.tscn").instantiate()
		card.spell_name = random_spell
		card.location = player.position
		$spellcardWorld.add_child(card)

	start_level(level)

func pause_game():
	pass



func _process(delta: float) -> void:
	level_points = get_tree().get_node_count_in_group("enemies")

	if Input.is_action_just_pressed("ui_accept"):
		spawn_enemy() 
	if level_points <= 0:
		next_level()

	if can_spawn:
		select_spell()
