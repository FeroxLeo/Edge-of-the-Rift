extends CharacterBody2D

const acc = 25
const max_speed = 80
const friction = 80

var motion = vector2()

func _physics_process(delta):
	input_x = Input.get_action_strength("ui_right")
	
