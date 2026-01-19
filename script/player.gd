extends CharacterBody2D


const maxspeed = 800.0
const startspeed = 400
var speed = startspeed
const jump_velocity = -600.0
var saved_direction = 1
var can_dash: bool = true
var can_reset_dash: bool = true
var jump_cancel: bool
var is_currently_dashing: bool = false
var can_double_jump: bool = false
var mana_pool: float = 0
var have_cast_spell: bool = false
const attack_cooldown: float = 0.4
var can_attack: bool = true
var can_attack_iswaiting: bool = false
var selected_spell = "shield"
var can_be_hit: bool
var is_hit: bool = false
var current_mana: int
var current_health: int
const max_mana: int = 100
const max_health: int = 80
const basic_damage: int = 6
const spell_damage = ({
	"fireball_base": 12,
	"fireball_linger": 4,
	"shield": 3,
	"missiles_individual": 4,
	"laser": 8,
	"power_slash": round(basic_damage * 2.5),
	"bomb_base": 8,
	"bomb_linger": 9
})
const spell_cost = 100/3
var is_alive: bool

var is_casting:bool
var is_attacking:bool
var is_walking:bool
var is_airborne:bool
var is_pogo:bool

var direction = Vector2.RIGHT
var saving_direction = direction


func spell_casting(spell: String):
	if current_mana >= spell_cost:
		is_casting = true
		current_mana -= spell_cost
		have_cast_spell = true
		
		if spell == "fireball":
			var clone = preload("res://elements/spells/fireball.tscn").instantiate()
			get_parent().get_node("spellWorld").add_child(clone)
		elif spell == "shield":
			var clone = preload("res://elements/spells/shield.tscn").instantiate()
			get_parent().get_node("spellWorld").add_child(clone)
		elif spell == "laser":
			var clone = preload("res://elements/spells/laser.tscn").instantiate()
			get_parent().get_node("spellWorld").add_child(clone)
		elif spell == "bomb":
			var clone = preload("res://elements/spells/bomb.tscn").instantiate()
			get_parent().get_node("spellWorld").add_child(clone)
		elif spell == "power_slash":
			var clone = preload("res://elements/spells/power_slash.tscn").instantiate()
			get_parent().get_node("spellWorld").add_child(clone)

		await get_tree().create_timer(0.4).timeout
		is_casting = false
		have_cast_spell = false
		


func slash_attack(direction_of_attack):
	can_attack = false
	is_attacking = true
	if direction_of_attack == "directional":
		$SlashSide/Sprite2D.visible = true
		$SlashSide/CollisionShape2D.disabled = false
		await get_tree().create_timer(0.1).timeout
		$SlashSide/CollisionShape2D.disabled = true
		$SlashSide/Sprite2D.visible = false
	elif direction_of_attack == "down":
		is_pogo=true
		$SlashDown/CollisionShape2D.disabled = false
		$SlashDown/Sprite2D.visible = true
		await get_tree().create_timer(0.1).timeout
		$SlashDown/CollisionShape2D.disabled = true
		$SlashDown/Sprite2D.visible = false
	await get_tree().create_timer(0.2).timeout
	is_attacking = false
	is_pogo = false

func jump_action(triggered_event):
	if triggered_event == "jump":
		velocity.y = jump_velocity
	else:
		velocity.y = 0

func pogo(pogo_strength):
	velocity.y = pogo_strength
	if !can_double_jump:
		can_double_jump = true
	if !can_dash:
		can_dash = true

func dash_action(dash_speed):
	is_currently_dashing = true
	if speed < maxspeed:
		speed = maxspeed

	velocity.x += dash_speed * saved_direction
	velocity.y = 0
	await get_tree().create_timer(0.2).timeout
	is_currently_dashing = false

func regain_mana():
	if current_mana < max_mana:
		var mana_pool = 100/9
		if current_mana + mana_pool >= max_mana:
			current_mana = max_mana
		else:
			current_mana += mana_pool



func regain_attack_allowance():
	if !can_attack and !can_attack_iswaiting:
		can_attack_iswaiting = true
		await get_tree().create_timer(0.5).timeout
		if !can_attack:
			can_attack = true
			can_attack_iswaiting = false

func regain_control(wait_time):
	await get_tree().create_timer(wait_time).timeout
	is_hit = false

func _ready() -> void:
	current_mana = max_mana
	current_health = max_health
	is_alive = true
	$SlashSide/CollisionShape2D.disabled = true
	$SlashDown/CollisionShape2D.disabled = true


func _physics_process(delta: float) -> void:
	if is_alive:
		if current_health <= 0:
			is_alive = false

		if saved_direction != direction.x:
			$AnimatedSprite2D.scale.x *= -1
			saved_direction = direction.x

		if not is_on_floor():
			is_airborne = true
		else:
			is_airborne = false

#var is_casting
#var is_attacking
#var is_walking
#var is_airborne
#var is_pogo


		if (is_airborne and !is_casting and !is_attacking):
			if velocity.y < 0:
				$AnimatedSprite2D.play("Jump")
			else:
				$AnimatedSprite2D.play("Fall")
		elif (is_airborne and is_casting):
			if velocity.y < 0:
				$AnimatedSprite2D.play("Jump_cast")
			else:
				$AnimatedSprite2D.play("Fall_cast")
		elif (is_airborne and is_attacking and !is_pogo):
			if velocity.y < 0:
				$AnimatedSprite2D.play("Jump_attack")
			else:
				$AnimatedSprite2D.play("Fall_attack")
		elif (is_airborne and is_attacking and is_pogo):
			if velocity.y < 0:
				$AnimatedSprite2D.play("Jump_pogo")
			else:
				$AnimatedSprite2D.play("Fall_Pogo")
		elif (!is_airborne):
			if (is_attacking):
				$AnimatedSprite2D.play("Attack")
			elif (!is_walking and is_casting):
				$AnimatedSprite2D.play("Cast")
			elif (is_walking and is_casting):
				$AnimatedSprite2D.play("Walk_cast")
			elif (is_walking):
				$AnimatedSprite2D.play("Walk")
			else:
				$AnimatedSprite2D.play("Idle")


		if not is_on_floor() and !is_currently_dashing:
			velocity += get_gravity() * delta
		if is_on_floor():
			if !jump_cancel:
				jump_cancel = true
			if !can_dash and can_reset_dash:
				can_dash = true
			if !can_double_jump:
				can_double_jump = true
			if velocity.x != 0:
				is_walking = true
			else:
				is_walking = false


		regain_attack_allowance()
		
		if !is_hit:
			if Input.is_action_just_pressed("Jump"):
				if is_on_floor():
					jump_action("jump")
				elif !is_on_floor() and can_double_jump:
					jump_action("jump")
					can_double_jump = false
					if !can_dash:
						can_dash = true
			if Input.is_action_just_released("Jump") and jump_cancel:
				jump_action("cancel")
				jump_cancel = false

			if Input.is_action_just_pressed("Slash") and can_attack:
				if Input.is_action_pressed("ui_down") and !is_on_floor():
					slash_attack("down")
				elif Input.is_action_pressed("ui_up"):
					slash_attack("up")
				else:
					slash_attack("directional")


			if Input.is_action_just_pressed("SpecialAction"):
				if !have_cast_spell:
					spell_casting(selected_spell)

			if Input.is_action_just_pressed("Dash") and can_dash:
				dash_action(1000)
				can_dash = false
				can_reset_dash = false
				await get_tree().create_timer(1).timeout
				can_reset_dash = true

			# Get the input direction and handle the movement/deceleration.
			# As good practice, you should replace UI actions with custom gameplay actions.
			if Input.is_action_pressed("ui_left"):
				direction = Vector2.LEFT
			if Input.is_action_pressed("ui_right"):
				direction = Vector2.RIGHT
			if (Input.is_action_pressed("ui_left") or Input.is_action_pressed("ui_right")) and !is_currently_dashing:
				if speed < maxspeed:
					speed += 1
				velocity.x = direction.x * speed
			else:
				if !is_currently_dashing:
					velocity.x = move_toward(velocity.x, 0, speed)
					if speed > startspeed:
						speed -= 3
						if speed < startspeed:
							speed = startspeed
			if Input.is_key_pressed(KEY_F):
				current_health += 10


		else:
			regain_control(0.4)

		move_and_slide()
