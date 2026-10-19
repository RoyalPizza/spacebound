class_name Kevin
extends Node2D

@export var talk_text: String = "He says he definitley has your back"
@export var check_text: String = "Looks like he is swipping right on some app"
@export var fight_text: String = "Kevin pokes you in your eyes and runs away..."

@export var give_item_text: String = "Kevin takes the pizza and says he hasn't eaten in weeks."
@export var use_item_text: String = "You slap Kevin with the Pizza"

func _ready() -> void:
	Quest.quest_completed.connect(quest_completed)
	process_mode = Node.PROCESS_MODE_DISABLED
	visible = false

func interact_talk() -> void:
	await UI.show_simple_dialogue(talk_text)

func interact_check() -> void:
	await UI.show_simple_dialogue(check_text)

func give_item(item: GameKeys.EntityEnum) -> void:
	Inventory.modify_items(item, -1)
	if item == GameKeys.EntityEnum.Pile:
		await UI.show_simple_dialogue("Kevin thanks you for your charity and puts it on his head.")
	else:
		await UI.show_simple_dialogue(give_item_text)

func quest_completed(quest: GameKeys.Quest) -> void:
	if quest != GameKeys.Quest.PizzaCollector:
		return
	process_mode = Node.PROCESS_MODE_ALWAYS
	visible = true

