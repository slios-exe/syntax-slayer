extends Area2D

var triggered := false

func _on_body_entered(body):
	if triggered:
		return

	if body.is_in_group("player"):
		triggered = true
		
		$encounter.pitch_scale = 0.25
		$encounter.play()
		body.can_move = false
		body.velocity = Vector2.ZERO
		
		var message = body.get_node("message")

		message.text = "Error Detected"
		message.visible = true

		await get_tree().create_timer(1.5).timeout

		get_tree().change_scene_to_file("res://Battle.tscn")
