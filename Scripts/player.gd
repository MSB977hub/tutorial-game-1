extends CharacterBody2D


@onready var animated_sprite: AnimatedSprite2D = $AnimatedSprite2D
func _ready() -> void:
	add_to_group("player")
	# added to player grp so that kill screen can access


#controlling the phy, flipping and animation
const SPEED = 120.0
const JUMP_VELOCITY = -330.0
var hurt_time = 0
func _physics_process(delta: float) -> void:
	# Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * delta

	# Handle jump.
	if Input.is_action_just_pressed("jump") and is_on_floor():
		velocity.y = JUMP_VELOCITY

	# Get the input direction and handle the movement/deceleration.
	var direction := Input.get_axis("move_left", "move_right")
	
	# flip
	if direction>0:
		animated_sprite.flip_h=false
	elif direction<0:
		animated_sprite.flip_h=true
	
	# animation
	if hurt_time > 0:
		hurt_time -= delta
		# stalls the animation thing
	elif is_on_floor():
		if direction == 0:
			animated_sprite.play("idle")
		else :
			animated_sprite.play("run")
	else:
		animated_sprite.play("jump")
		
	#move
	if direction:
		velocity.x = direction * SPEED
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)

	move_and_slide()
	

#added health death
@onready var health_bar: Sprite2D = $Healthbar/Under_sprite
@onready var over_sprite: Sprite2D = $Healthbar/Over_sprite
@onready var timer: Timer = $Timer
var full_health = 100
var health = full_health

func get_health():
	return health

func take_damage(amount: int,type='def') -> void:
	if health <= 0:
		return
	health -= amount
	over_sprite.region_rect.size.x = 104 * max(health, 0) / 100
	#this region rect is the crop handling
	hurt_time=0.4
	animated_sprite.play("hurt")
	
	#death animation
	if health <= 0:
		hurt_time=999
		if type == 'def':
			animated_sprite.play("death")
			Engine.time_scale=0.5 #scales time down(looks cool)
			timer.start()
		elif type == 'burn':
			animated_sprite.play("burn")
			timer.start(1.5)
		basic.death_coins()


func _on_timer_timeout() -> void:
	Engine.time_scale=1
	timer.stop()
	get_tree().reload_current_scene.call_deferred()
	
