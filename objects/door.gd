extends Node2D


@onready var door_sprite: AnimatedSprite2D = $DoorSprite
@onready var door_collision: CollisionShape2D = $DoorBody/CollisionShape2D
@onready var interaction_prompt: Label = $InteractionPrompt


enum DoorState {
	CLOSED,
	OPENING,
	OPEN,
	CLOSING
}


var state: DoorState = DoorState.CLOSED
var player_nearby := false


func _unhandled_input(event: InputEvent) -> void:
	if not player_nearby:
		return

	if not event.is_action_pressed("interact"):
		return

	if state == DoorState.CLOSED:
		open_door()

	elif state == DoorState.OPEN:
		close_door()


func open_door() -> void:
	state = DoorState.OPENING

	door_collision.disabled = true
	interaction_prompt.visible = false

	door_sprite.play("open")

	await door_sprite.animation_finished

	state = DoorState.OPEN
	interaction_prompt.text = "Press E to close"
	
	if player_nearby:
		interaction_prompt.visible = true


func close_door() -> void:
	state = DoorState.CLOSING

	interaction_prompt.visible = false

	door_sprite.play("close")

	await door_sprite.animation_finished

	door_collision.disabled = false

	state = DoorState.CLOSED
	interaction_prompt.text = "Press E to open"

	if player_nearby:
		interaction_prompt.visible = true


func _on_interaction_area_body_entered(body: Node2D) -> void:
	if body.is_in_group("player"):
		player_nearby = true
		interaction_prompt.text = "Press E to open"
		interaction_prompt.visible = true
	

func _on_interaction_area_body_exited(body: Node2D) -> void:
	if body.is_in_group("player"):
		player_nearby = false
		interaction_prompt.visible = false
