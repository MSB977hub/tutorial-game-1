extends Area2D


var player: CharacterBody2D

func _on_body_entered(body: Node2D) -> void:
	if body.is_in_group("player"):
		player = body
		if player.full_health - player.get_health() <= 20 :
			player.take_damage(-( player.full_health - player.get_health() ) )
		else:
			player.take_damage(-20)
		queue_free()
