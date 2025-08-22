extends CharacterBody2D

@onready var polygon_2d: Polygon2D = $Polygon2D
@onready var collision_polygon_2d: CollisionPolygon2D = $CollisionPolygon2D

func _ready() -> void:
	pass

func _physics_process(_delta: float) -> void:
	
	if Input.is_action_pressed("left"):
		polygon_2d.scale.x = -abs(scale.x)
		collision_polygon_2d.scale.x = -abs(scale.x)
		velocity = Vector2(-100, 0)
	elif Input.is_action_pressed("right"):
		polygon_2d.scale.x = abs(scale.x)
		collision_polygon_2d.scale.x = abs(scale.x)
		velocity = Vector2(100, 0)
	else:
		velocity = Vector2.ZERO
	move_and_slide()
	
	print("Left:", Input.is_action_pressed("left"),
		" Right:", Input.is_action_pressed("right"),
		" dir:", Input.get_axis("left","right"),
		" scale.x:", scale.x)
