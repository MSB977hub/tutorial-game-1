extends Node2D

@onready var animated_sprite: AnimatedSprite2D = $AnimatedSprite2D
var woken = false
var WAKE_DISTANCE = 120


func _ready() -> void:
	animated_sprite.animation = "awaken"
	animated_sprite.stop()    # stuck on 1st frame

func _process(_delta: float) -> void:
	if woken:
		return
	var player: CharacterBody2D = $"../../player"
	var dist = animated_sprite.global_position.distance_to(player.global_position)
	# dist b/w 2 points (scalar)
	if dist < WAKE_DISTANCE:
		wake()
func wake():
	woken = true
	animated_sprite.play("awaken")
	await animated_sprite.animation_finished
	animated_sprite.play("idle")
