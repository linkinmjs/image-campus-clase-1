extends CharacterBody2D

@onready var polygon_2d: Polygon2D = $Polygon2D
@onready var collision_polygon_2d: CollisionPolygon2D = $CollisionPolygon2D

@export var jump_force := -500
@export var speed := 100

var gravity = ProjectSettings.get_setting("physics/2d/default_gravity")

func _ready() -> void:
	pass

func _physics_process(delta: float) -> void:
	
	if Input.is_action_pressed("left"):
		polygon_2d.scale.x = -abs(scale.x)
		collision_polygon_2d.scale.x = -abs(scale.x)
		velocity.x = -speed
	elif Input.is_action_pressed("right"):
		polygon_2d.scale.x = abs(scale.x)
		collision_polygon_2d.scale.x = abs(scale.x)
		velocity.x = speed
	else:
		velocity.x = 0
		
	if Input.is_action_pressed("jump") and is_on_floor():
		velocity.y = jump_force
		
	if not is_on_floor():
		velocity.y += gravity * delta
		
	move_and_slide()
	#move_and_collide(velocity * delta)
