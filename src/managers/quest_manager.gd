class_name QuestManager
extends Node

signal quest_completed(quest: GameKeys.Quest)

var quests_completed: Dictionary[GameKeys.Quest, bool]
var quests_name: Dictionary[GameKeys.Quest, String]
var quests_description: Dictionary[GameKeys.Quest, String]

var specialpizzas_collected: int = 0

@onready var sfx_player: AudioStreamPlayer = AudioStreamPlayer.new()

func _enter_tree() -> void:
	_setup_quests()

func _ready() -> void:
	add_child(sfx_player)
	sfx_player.stream = load("res://audio/tune.ogg")

func get_quest_completed(quest: GameKeys.Quest) -> bool:
	return quests_completed.get(quest, false)

func get_quest_name(quest: GameKeys.Quest) -> String:
	return quests_name.get(quest, "Invalid")

func get_quest_description(quest: GameKeys.Quest) -> String:
	return quests_description.get(quest, "Invalid")

func collected_specialpizza() -> void:
	specialpizzas_collected += 1
	if specialpizzas_collected == 3:
		quests_completed[GameKeys.Quest.PizzaCollector] = true
		quest_completed.emit(GameKeys.Quest.PizzaCollector)
		sfx_player.play()
		# TODO: move this to a listener for the emitter instead. To keep this code a tad smaller
		var dialogue_control: DialogueControl = UI.create_dialogue()
		var quest_name: String = get_quest_name(GameKeys.Quest.PizzaCollector)
		dialogue_control.show_text(quest_name + " Completed!")
	else:
		quests_completed[GameKeys.Quest.PizzaCollector] = false

func _setup_quests() -> void:
	quests_completed[GameKeys.Quest.PizzaCollector] = false
	quests_name[GameKeys.Quest.PizzaCollector] = "Special Pizza Collector"
	quests_description[GameKeys.Quest.PizzaCollector] = "Collected all the super secret pizzas!"

	quests_completed[GameKeys.Quest.AteTrash] = false
	quests_name[GameKeys.Quest.AteTrash] = "Ate Trash"
	quests_description[GameKeys.Quest.AteTrash] = "You dont waste any food!"
