extends Area2D

@onready var timer: Timer = $Timer
var player: CharacterBody2D

func _on_body_entered(body: Node2D) -> void:
	if body.is_in_group("player"):
		player = body
		player.take_damage(20)
		timer.start()
			
# timer starts and constantly loops till i dont stop the timer 
#(not turning on oneshot)

func _on_timer_timeout() -> void:
	player.take_damage(20)
	if player.get_health()<=0 :
		timer.stop()


func _on_body_exited(body: Node2D) -> void:
	if body == player:
		timer.stop()
		player = null
