extends Node2D

var health = 20

# movement
@onready var ray_r: RayCast2D = $RayCast2D_right
@onready var ray_l: RayCast2D = $RayCast2D_left
@onready var animated_sprite: AnimatedSprite2D = $AnimatedSprite2D
const speed = 60
var direction = 1




#turning
func _process(delta: float) -> void:
	if ray_r.is_colliding():
		direction = -1
		animated_sprite.flip_h = true
	if ray_l.is_colliding():
		direction = 1
		animated_sprite.flip_h = false
	position.x += speed * delta * direction

	if player == null:
		return

	cooldown -= delta
	var dist = animated_sprite.global_position.distance_to(player.global_position)
	if dist > SHOOT_DISTANCE:
		return

	if cooldown <= 0:
		shoot(player)
		cooldown = SHOOT_EVERY

const BALL = preload("res://Scenes/slime_ball.tscn")
const SHOOT_DISTANCE = 120.0
const SHOOT_EVERY = 2.0 
@onready var player: CharacterBody2D = $"../../player"
var cooldown := 0.5

func shoot(player1: Node2D) -> void:
	var ball = BALL.instantiate()
	get_parent().add_child(ball)
	ball.global_position = animated_sprite.global_position + Vector2(0, -6)
	ball.launch(player1.global_position + Vector2(0, -8))
	
