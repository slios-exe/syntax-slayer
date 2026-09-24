extends Node2D

var questions = [
	{
		"question": '1.\nname = \"Kleo\nprint(name)',
		"answer": "SyntaxError",
	},
	{
		"question": "2.\nage = \"21\"\nprint(age + 5)",
		"answer": "TypeError",
	},
	{
		"question": "3.\nprice = 99.50\nquantity = \"2\"\ntotal = price * quantity\nprint(total)",
		"answer": "TypeError",
	},
	{
		"question": "4.\nstudent_name = Kleo\nprint(student_name)",
		"answer": "NameError",
	},
	{
		"question": "5.\nscore = 95\nprint(\"Your score is \" + score)",
		"answer": "TypeError",
	}
]

var current_question
var lives = 3 

@onready var question_label = $Control/Panel/Question
@onready var answer_input = $Control/Answer
@onready var submit_button = $Control/submit
@onready var rightorwrong = $Control/row
@onready var heart1 = $Control/uppercontainer/livescontainer/H1
@onready var heart2 = $Control/uppercontainer/livescontainer/H2
@onready var heart3 = $Control/uppercontainer/livescontainer/H3

var HeartFull = preload("res://addons/addedImages/BtlImg/HLives.png")
var HeartNone = preload("res://addons/addedImages/BtlImg/HDeaths.png")


func _ready():
	
	current_question = questions.pick_random()

	question_label.text = current_question["question"]
	update_lives()

	submit_button.pressed.connect(_on_submit_pressed)
	
func update_lives():
	heart1.texture = HeartFull if lives >= 1 else HeartNone
	heart2.texture = HeartFull if lives >= 2 else HeartNone
	heart3.texture = HeartFull if lives >= 3 else HeartNone

func animate_lost_heart(heart):
	for i in range(2):
		heart.texture = HeartNone
		await get_tree().create_timer(0.2).timeout
		
		heart.texture = HeartFull
		await get_tree().create_timer(0.2).timeout
	
	heart.texture = HeartNone

func _on_submit_pressed():
	var player_answer = answer_input.text.to_lower().replace(" ", "").strip_edges()
	var correct_answer = current_question["answer"].to_lower().replace(" ", "")

	if player_answer == correct_answer:
		rightorwrong.text = "Right"
		submit_button.disabled = true
		answer_input.editable = false
		await get_tree().create_timer(1.5).timeout
		
		var error = get_tree().change_scene_to_file("res://schoolinterior.tscn")
		
	else:
		lives -= 1

	var lost_heart

	if lives == 2:
		lost_heart = heart3
	elif lives == 1:
		lost_heart = heart2
	elif lives == 0:
		lost_heart = heart1

	if lost_heart:
		await animate_lost_heart(lost_heart)

	rightorwrong.text = "Wrong, Try again"

	if lives > 0:
		answer_input.clear()

	else:
		rightorwrong.text = "Game Over!"
		submit_button.disabled = true
		answer_input.editable = false

		await get_tree().create_timer(1.5).timeout
		get_tree().change_scene_to_file("res://schoolinterior.tscn")
		
