extends Node2D

@onready var timer: Timer = $Timer
@onready var player = get_tree().get_first_node_in_group('player')
@onready var animated_sprite = player.get_child(0)
@export_file("*.tscn") var next_level: String
@export var teleport_target: Node2D
const wait = 0.7

func _on_area_2d_body_entered(body: Node2D) -> void:
	if body.is_in_group("player"):
		player.hurt_time = wait
		animated_sprite.play('warp')
		timer.start(wait)

func _on_timer_timeout() -> void:
	if teleport_target:
		player.global_position = teleport_target.global_position
	else:
		basic.save_coins()
		if next_level == 'res://Levels/lvl_0.tscn':
			basic.curr_coins = 0
			basic.saved_coins = 0
		get_tree().change_scene_to_file.call_deferred(next_level)
