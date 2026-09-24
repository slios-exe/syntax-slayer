extends Control
# Slot 1
@onready var slot1 = $Panel/L1
@onready var LButton1 = $Panel/L1/Load1
@onready var SlotMessage1 = $Panel/L1/Slot1
@onready var Stage1M = $Panel/L1/Stage
@onready var StageNum1 = $Panel/L1/NStage1
@onready var Level1M = $Panel/L1/Level1
@onready var levelNum1 = $Panel/L1/NLevel1
@onready var UserN1 = $Panel/L1/Username1

# Slot 2
@onready var slot2 = $Panel/L2
@onready var LButton2 = $Panel/L2/Load2
@onready var SlotMessage2 = $Panel/L2/Slot2
@onready var Stage2M = $Panel/L2/Stage2
@onready var StageNum2 = $Panel/L2/NStage2
@onready var Level2M = $Panel/L2/Level2
@onready var levelNum2 = $Panel/L2/NLevel2
@onready var UserN2 = $Panel/L2/Username2

# Slot 3/
@onready var slot3 = $Panel/L3
@onready var LButton3 = $Panel/L3/Load3
@onready var SlotMessage3 = $Panel/L3/Slot3
@onready var Stage3M = $Panel/L3/Stage3
@onready var StageNum3 = $Panel/L3/NStage3
@onready var Level3M = $Panel/L3/Level3
@onready var levelNum3 = $Panel/L3/NLevel3
@onready var UserN3 = $Panel/L3/Username3


var LoadCheck = preload("res://addons/addedImages/Loadgame/Saved_New.png")
var LoadNone = preload("res://addons/addedImages/Loadgame/Empty.png")

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body

func _on_back_btn_pressed() -> void:
	get_tree().change_scene_to_file("res://main_menu.tscn")


func _on_load_1_pressed() -> void:
	get_tree().change_scene_to_file("res://character_customization.tscn")
