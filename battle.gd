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
@onready var lives_label = $Control/lives



func _ready():
	
	current_question = questions.pick_random()

	question_label.text = current_question["question"]
	lives_label.text = "Lives" + str(lives)

	submit_button.pressed.connect(_on_submit_pressed)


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
		lives_label.text = "Lives" + str(lives)
		rightorwrong.text = "Wrong, Try again"
		
		if lives > 0:
			answer_input.clear()
			
		else:
			rightorwrong.text = "Game Over!"
			submit_button.disabled = true
			answer_input.editable = false

			await get_tree().create_timer(1.5).timeout
			
			var error = get_tree().change_scene_to_file("res://schoolinterior.tscn")
		
