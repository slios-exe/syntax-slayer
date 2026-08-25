extends Area2D

@export_file("*.tscn") var destination_scene: String
@export var destination_spawn: String = "SchoolExitSpawn"
@onready var interaction_label: Label = $doorentrance 

var player_nearby: CharacterBody2D = null

func _on_body_entered(body: Node2D) -> void:
	if body.is_in_group("player"):
		player_nearby = body
		print("PLAYER ENTERED DOOR AREA")
		interaction_label.text = "Tap to Interact"
		interaction_label.visible = true

func _on_body_exited(body: Node2D) -> void:
	if body == player_nearby:
		player_nearby = null
		print("PLAYER LEFT DOOR AREA")
		interaction_label.visible = false

# Fires only when you tap/click inside the Area2D shape
func _on_input_event(_viewport: Node, event: InputEvent, _shape_idx: int) -> void:
	if player_nearby != null and event is InputEventMouseButton and event.pressed == false:
		print("Tapped inside Area2D - entering")
		print("Destination:", destination_scene)
		print("Spawn:", destination_spawn)

		interaction_label.visible = false   # hide label once tapped
		Transition.change_scene(destination_scene, destination_spawn)
