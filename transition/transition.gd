extends CanvasLayer

@onready var fade_rect: ColorRect = $ColorRect


func change_scene(scene_path: String, spawn_name: String) -> void:
	# Fade to black
	var fade_out := create_tween()
	fade_out.tween_property(fade_rect, "color:a", 1.0, 0.35)
	await fade_out.finished

	# Change scene
	get_tree().change_scene_to_file(scene_path)

	# Wait for the new scene to load
	await get_tree().process_frame

	# Find the player
	var player := get_tree().get_first_node_in_group("player")

	if player != null:
		var spawn := get_tree().current_scene.get_node_or_null(
			"SpawnPoints/" + spawn_name
		)

		if spawn != null:
			player.global_position = spawn.global_position

	# Fade back in
	var fade_in := create_tween()
	fade_in.tween_property(fade_rect, "color:a", 0.0, 0.35)
