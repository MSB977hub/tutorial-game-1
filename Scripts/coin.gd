extends Area2D


var coins = 0
func _on_body_entered(_body: Node2D) -> void:
	print('Ohh!! a coin')
	basic.curr_coins += 1
	queue_free()# remove coin out 
