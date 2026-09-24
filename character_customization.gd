extends Control

@onready var name_input = $Panel/Name
@onready var age_input = $Panel/Age
@onready var boy_button = $Panel/Boy
@onready var girl_button = $Panel/Girl
@onready var save_button = $Panel/Save
@onready var player = $Panel/player

var gender: String = ""
var appearance = 0


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	save_button.disabled = true
	
	name_input.text_changed.connect(_check_inputs)
	age_input.text_changed.connect(_check_inputs)
	boy_button.pressed.connect(_on_boy_pressed)
	girl_button.pressed.connect(_on_girl_pressed)
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_save_pressed() -> void:
	
	var characterdata = {
		"name": name_input.text,
		"age": int(age_input.text),
		"gender": gender
	}
	
	get_tree().change_scene_to_file("res://main.tscn")


func _on_clear_pressed() -> void:
	get_tree().change_scene_to_file("res://loadgame.tscn")


func _on_boy_pressed() -> void:
	gender = "Boy"
	_check_inputs() 

func _on_girl_pressed() -> void:
	gender = "Girl"
	_check_inputs()
	
func _check_inputs():
	var name_filled = name_input.text.strip_edges() != ""
	var age_filled = age_input.text.strip_edges() != ""
	var gender_filled = gender != ""

	save_button.disabled = not (name_filled and age_filled and gender_filled)
