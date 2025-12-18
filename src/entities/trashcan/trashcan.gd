class_name Trashcan
extends Node2D

@export var talk_text: String = "The trashcan agrees...."
@export var check_text: String = "This pizza smells... cheesy...."
@export var fight_text: String = "Trash cans are indestructable."

func _ready() -> void:
	Quest.quest_completed.connect(quest_completed)
	process_mode = Node.PROCESS_MODE_DISABLED
	visible = false


func interact_talk() -> void:
	await UI.show_simple_dialogue(talk_text)

func interact_check() -> void:
	await UI.show_simple_dialogue(check_text)
	Inventory.modify_items(GameKeys.EntityEnum.Pizza, 1000)

func quest_completed(quest: GameKeys.Quest) -> void:
	if quest != GameKeys.Quest.PizzaCollector:
		return
	process_mode = Node.PROCESS_MODE_ALWAYS
	visible = true
