extends Label

@onready var score_sys: Label = $"."

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	score_sys.text = 'Your Score is \n \n' + str(basic.curr_coins)
	
