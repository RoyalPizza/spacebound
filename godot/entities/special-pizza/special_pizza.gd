extends Entity
## A suspicious pizza. Checking it asks whether to eat it.


## Text when talked to.
@export var talk_text: String = "The pizza agrees."
## Text when checked, before the eat question.
@export var check_text: String = "You smell the pizza, but it smells a bit fishy..."
## Text when fought.
@export var fight_text: String = DEFAULT_FIGHT_TEXT


func interact_talk(dialogue: DialogueControl) -> void:
	dialogue.queue_line(talk_text)


func interact_check(dialogue: DialogueControl) -> void:
	dialogue.queue_line(check_text)
	dialogue.queue_choice("Do you want to eat it?", ["Yes", "No"], _on_eat_chosen.bind(dialogue))


func interact_fight(dialogue: DialogueControl) -> void:
	dialogue.queue_line(fight_text)


func _on_eat_chosen(option: String, dialogue: DialogueControl) -> void:
	if option == "Yes":
		# TODO: play a vomit sound and subtract 1 health.
		dialogue.queue_line("That was gross!")
