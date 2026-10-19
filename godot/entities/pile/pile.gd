class_name Pile
extends Node2D

@export var talk_text: String = "Kev.. I mean the pile agrees."
@export var check_text: String = "I think heather said she wanted a hat like this...."
@export var fight_text: String = "Why fight what you made yourself?"

@export var give_item_text: String = "The pile accepts your sacrifice"
@export var use_item_text: String = "The pile accepts your sacrifice"

func interact_talk() -> void:
	await UI.show_simple_dialogue(talk_text)

func interact_check() -> void:
	await UI.show_simple_dialogue(check_text)
	Inventory.modify_items(GameKeys.EntityEnum.Pile, 1)
