extends CharacterBody2D

const acc = 25
var max_speed = 70
const friction = 100

var motion = Vector2()

var is_running = null
const walk_speed = 70
const run_speed = 100

func _physics_process(delta):
	var input = Vector2()
	input.x = Input.get_action_strength("ui_right") - Input.get_action_strength("ui_left")
	input.y = Input.get_action_strength("ui_down") - Input.get_action_strength("ui_up")
	input = input.normalized()
	
	if Input.is_action_pressed("run"):
		is_running = true
	
	if Input.is_action_just_released("run"):
		is_running = false
	
	if input != Vector2.ZERO:
		
		if input.x > 0:
			if is_running == true:
				$AnimatedSprite2D.play("run")
			else:
				$AnimatedSprite2D.play("walk")
			$AnimatedSprite2D.flip_h = false
		else:
			if is_running == true:
				$AnimatedSprite2D.play("run")
			else:
				$AnimatedSprite2D.play("walk")
			$AnimatedSprite2D.flip_h = true
			
		 
			
			
		if is_running == true:
			max_speed = run_speed
		else:
			max_speed = walk_speed
		
		motion += input * acc * delta
		motion = motion.limit_length(max_speed * delta)
	else:
		$AnimatedSprite2D.play("idle")
		motion = motion.move_toward(Vector2.ZERO, friction * delta)
		
	move_and_collide(motion) 
	
	
	
	
