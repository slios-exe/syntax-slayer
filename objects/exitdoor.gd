extends Area2D

@export_file("*.tscn") var destination_scene: String
@export var destination_spawn: String = "SchoolEntranceSpawn"

var player_nearby: CharacterBody2D = null


func _on_body_entered(body: Node2D) -> void:
	if body.is_in_group("player"):
		player_nearby = body
		print("PLAYER ENTERED DOOR AREA")


func _on_body_exited(body: Node2D) -> void:
	if body == player_nearby:
		player_nearby = null
		print("PLAYER LEFT DOOR AREA")


func _process(_delta: float) -> void:
	if player_nearby != null:
		if Input.is_action_just_pressed("interact"):
			print("E PRESSED - ENTERING")
			print("Destination: ", destination_scene)
			print("Spawn: ", destination_spawn)

			Transition.change_scene(
				destination_scene,
				destination_spawn
			)
