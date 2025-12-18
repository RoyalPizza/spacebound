class_name Heather
extends Entity

@export var talk_text: String = "She glares at you and makes you feel very welcome."
@export var check_text: String = "You dont know what it is, but its really suddently freezing."
@export var give_item_text: String = "Heather takes it and doesnt say thank you"

func interact_talk() -> void:
	await UI.show_simple_dialogue(talk_text)

func interact_check() -> void:
	await UI.show_simple_dialogue(check_text)

func give_item(item: GameKeys.EntityEnum) -> void:
	Inventory.modify_items(item, -1)
	if item == GameKeys.EntityEnum.Pile:
		await UI.show_simple_dialogue("Heather glares at you...")
	elif item == GameKeys.EntityEnum.Kevin:
		await UI.show_simple_dialogue("Heather is married so sh... wait. Nevermind...")
	else:
		await UI.show_simple_dialogue(give_item_text)

