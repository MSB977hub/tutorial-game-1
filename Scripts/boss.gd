extends Area2D

@onready var timer: Timer = $Timer
@onready var player: CharacterBody2D = get_tree().get_first_node_in_group('player')
@onready var animation_sprite_2d: AnimatedSprite2D = $AnimationSprite2D
var speed = 105

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	global_position.y = player.global_position.y
	global_position.x += delta*speed


func _on_body_entered(body: Node2D) -> void:
	if body.is_in_group("player"):
		global_position.x += 98
		body.take_damage(100,'burn')
		set_process(false)
		animation_sprite_2d.play('kill')
		
