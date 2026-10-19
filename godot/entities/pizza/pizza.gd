extends Entity
## A pizza on the ground. Checking it picks it up.


## Text when talked to.
@export var talk_text: String = "Do you normally talk to your food?"
## Text when checked, before it is picked up.
@export var check_text: String = "Looks tasty! I should take it."
## Text when fought.
@export var fight_text: String = DEFAULT_FIGHT_TEXT


func interact_talk(dialogue: DialogueControl) -> void:
	dialogue.queue_line(talk_text)


func interact_check(dialogue: DialogueControl) -> void:
	dialogue.queue_line(check_text)
	Inventory.modify(entity_info, 1)
	queue_free()


func interact_fight(dialogue: DialogueControl) -> void:
	dialogue.queue_line(fight_text)


func interact_use_tool(tool_info: EntityInfo, dialogue: DialogueControl) -> void:
	match tool_info.id:
		EntityId.Value.SOAP:
			dialogue.queue_line("No one likes dirty %s." % entity_info.name)
		EntityId.Value.HAIR_CLIPPERS:
			dialogue.queue_line("There are no toppings on the %s now." % entity_info.name)
		EntityId.Value.TOASTER:
			dialogue.queue_line("Now the %s is extra crunchy!" % entity_info.name)
		_:
			super.interact_use_tool(tool_info, dialogue)
