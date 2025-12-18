class_name Justin
extends Entity

@export var talk_text: String = "mmmmmmmmmkay"
@export var check_text: String = "You feel magic in the air around him"
@export var fight_text: String = "Juins guns destroy the whole universe, he restores it and says dont try that again."

@export var give_item_text: String = "uhhmm. mkay."
@export var use_item_text: String = "mmmmmmmmmmmmmmmmmmmmkay"

func interact_talk() -> void:
	await UI.show_simple_dialogue(talk_text)

func interact_check() -> void:
	await UI.show_simple_dialogue(check_text)

func give_item(item: GameKeys.EntityEnum) -> void:
	await UI.show_simple_dialogue("No thanks.")