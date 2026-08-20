extends CharacterBody2D

@onready var target1 = $"../boy2D"
@onready var target2 = $"../girl2D"
@onready var animated_sprite = $antanim
@onready var detection_area = $Area2D   # must exist in the scene tree

@export var speed = 50
@export var wander_radius = 100
@export var wander_interval = 2

var original_position: Vector2
var wander_timer = 0.0
var wander_direction = Vector2.ZERO

enum State { WANDER, FIGHT }
var current_state = State.WANDER

func _ready():
	original_position = global_position
	detection_area.connect("body_entered", Callable(self, "_on_body_entered"))
	detection_area.connect("body_exited", Callable(self, "_on_body_exited"))

func _physics_process(delta):
	match current_state:
		State.WANDER:
			_wander(delta)
		State.FIGHT:
			_fight(delta)

func _wander(delta):
	wander_timer -= delta
	if wander_timer <= 0:
		wander_direction = Vector2(randf_range(-1,1), randf_range(-1,1)).normalized()
		wander_timer = wander_interval

	var target_pos = original_position + wander_direction * wander_radius
	var direction = (target_pos - global_position).normalized()
	velocity = direction * speed
	move_and_slide()

	animated_sprite.play("walk")

func _fight(_delta):
	var targets = [target1, target2]
	var closest = targets[0]
	var min_dist = global_position.distance_to(closest.global_position)

	for t in targets:
		var dist = global_position.distance_to(t.global_position)
		if dist < min_dist:
			min_dist = dist
			closest = t

	var direction = (closest.global_position - global_position).normalized()
	velocity = direction * speed
	move_and_slide()

	animated_sprite.flip_h = closest.global_position.x >= global_position.x
	animated_sprite.play("attack")

func _on_body_entered(body):
	if body.is_in_group("Player"):
		current_state = State.FIGHT

func _on_body_exited(body):
	if body.is_in_group("Player"):
		current_state = State.WANDER


func _on_area_2d_body_entered(body: Node2D) -> void:
	if body.is_in_group("Player"):
		current_state = State.FIGHT   # switch to fight mode

func _on_area_2d_body_exited(body: Node2D) -> void:
	if body.is_in_group("Player"):
		current_state = State.WANDER  # go back to wandering
