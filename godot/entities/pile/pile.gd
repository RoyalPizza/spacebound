extends Entity
## A pile. Checking it puts one in the bag, and the pile stays.


## Text when talked to.
@export var talk_text: String = "Kev.. I mean the pile agrees."
## Text when checked.
@export var check_text: String = "I think heather said she wanted a hat like this...."
## Text when fought.
@export var fight_text: String = "Why fight what you made yourself?"


func interact_talk(dialogue: DialogueControl) -> void:
	dialogue.queue_line(talk_text)


func interact_check(dialogue: DialogueControl) -> void:
	dialogue.queue_line(check_text)
	Inventory.modify(entity_info, 1)


func interact_fight(dialogue: DialogueControl) -> void:
	dialogue.queue_line(fight_text)
