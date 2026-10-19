extends Entity
## Justin, the wizard. Turns down every gift.


## Text when talked to.
@export var talk_text: String = "mmmmmmmmmkay"
## Text when checked.
@export var check_text: String = "You feel magic in the air around him"
## Text when fought.
@export var fight_text: String = (
		"Juins guns destroy the whole universe, he restores it and says dont try that again."
)
## Text when given an item.
@export var give_item_text: String = "No thanks."


func interact_talk(dialogue: DialogueControl) -> void:
	dialogue.queue_line(talk_text)


func interact_check(dialogue: DialogueControl) -> void:
	dialogue.queue_line(check_text)


func interact_fight(dialogue: DialogueControl) -> void:
	dialogue.queue_line(fight_text)


func interact_give(_item: EntityInfo, dialogue: DialogueControl) -> void:
	dialogue.queue_line(give_item_text)
