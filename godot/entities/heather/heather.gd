extends Entity
## Heather. Takes whatever she is given.


## Text when talked to.
@export var talk_text: String = "She glares at you and makes you feel very welcome."
## Text when checked.
@export var check_text: String = "You dont know what it is, but its really suddently freezing."
## Text when fought.
@export var fight_text: String = DEFAULT_FIGHT_TEXT
## Text when given anything without its own response.
@export var give_item_text: String = "Heather takes it and doesnt say thank you"


func interact_talk(dialogue: DialogueControl) -> void:
	dialogue.queue_line(talk_text)


func interact_check(dialogue: DialogueControl) -> void:
	dialogue.queue_line(check_text)


func interact_fight(dialogue: DialogueControl) -> void:
	dialogue.queue_line(fight_text)


func interact_give(item: EntityInfo, dialogue: DialogueControl) -> void:
	Inventory.modify(item, -1)
	match item.id:
		EntityId.Value.PILE:
			dialogue.queue_line("Heather glares at you...")
		EntityId.Value.KEVIN:
			dialogue.queue_line("Heather is married so sh... wait. Nevermind...")
		_:
			dialogue.queue_line(give_item_text)
