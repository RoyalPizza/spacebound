class_name Rat
extends Entity

@export var talk_text: String = "squeek squeeken squeek squeekerse"
@export var check_text: String = "Yup. Not tasty."
@export var fight_text: String = "He makes you a pizza as a peace offering."

func interact_talk() -> void:
	await UI.show_simple_dialogue(talk_text)

func interact_check() -> void:
	await UI.show_simple_dialogue(check_text)