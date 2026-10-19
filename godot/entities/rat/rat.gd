extends Entity
## A rat.


## Text when talked to.
@export var talk_text: String = "squeek squeeken squeek squeekerse"
## Text when checked.
@export var check_text: String = "Yup. Not tasty."
## Text when fought.
@export var fight_text: String = "He makes you a pizza as a peace offering."


func interact_talk(dialogue: DialogueControl) -> void:
	dialogue.queue_line(talk_text)


func interact_check(dialogue: DialogueControl) -> void:
	dialogue.queue_line(check_text)


func interact_fight(dialogue: DialogueControl) -> void:
	dialogue.queue_line(fight_text)
