extends CharacterBody2D

func _ready() -> void:
	pass

func _physics_process(_delta: float) -> void:
	
	if Input.is_action_pressed("left"):
		scale.x = -abs(scale.x)
		velocity = Vector2(-100, 0)
	elif Input.is_action_pressed("right"):
		scale.x =  abs(scale.x)
		velocity = Vector2(100, 0)
	else:
		velocity = Vector2.ZERO
	move_and_slide()
	
	print("Left:", Input.is_action_pressed("left"),
		" Right:", Input.is_action_pressed("right"),
		" dir:", Input.get_axis("left","right"),
		" scale.x:", scale.x)
