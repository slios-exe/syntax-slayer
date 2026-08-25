extends CharacterBody2D

@export var speed = 230
@onready var animated_sprite = $playeranim

@export var animation_speed = 0.1

func get_input():
	var input_direction = Input.get_vector("left", "right", "up", "down")
	velocity = input_direction * speed

func _physics_process(_delta):	
	var input_direction = Input.get_vector("left", "right", "up", "down")
	
	if input_direction.x != 0:
		animated_sprite.play("walk")
		animated_sprite.flip_h = input_direction.x < 0
	elif input_direction.y < 0:
		animated_sprite.play("upwalk")
	elif input_direction.y > 0:
		animated_sprite.play("downwalk")
	else:
		animated_sprite.play("idle")
		
	velocity = input_direction * speed
	move_and_slide()
