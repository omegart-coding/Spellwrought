extends Camera2D

@onready var player = get_tree().get_first_node_in_group("player")

var max_speed = 1000
var acceleration = 20000
var current_speed = 0

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass



# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	var target_position = player.position.x  + (50 * player.saved_direction)
	var distance_to_player = abs(target_position - position.x)
	var desired_speed = min(distance_to_player, max_speed) 
	current_speed = move_toward(current_speed, desired_speed, acceleration*delta)
	position.x = move_toward(position.x+ (5*player.saved_direction), target_position, current_speed*delta)
	
	position.y = player.position.y
	
	
  
