extends Entity
## A trash can full of pizza. Hidden until Special Pizza Collector is completed.


const PIZZA_INFO: EntityInfo = preload("res://entities/pizza/pizza_info.tres")
const PIZZA_REWARD: int = 1000

## Text when talked to.
@export var talk_text: String = "The trashcan agrees...."
## Text when checked, before the pizza is taken.
@export var check_text: String = "This pizza smells... cheesy...."
## Text when fought.
@export var fight_text: String = "Trash cans are indestructable."


func _ready() -> void:
	super._ready()
	Quest.quest_completed.connect(_on_quest_quest_completed)
	process_mode = Node.PROCESS_MODE_DISABLED
	visible = false


func interact_talk(dialogue: DialogueControl) -> void:
	dialogue.queue_line(talk_text)


func interact_check(dialogue: DialogueControl) -> void:
	dialogue.queue_line(check_text)
	Inventory.modify(PIZZA_INFO, PIZZA_REWARD)


func interact_fight(dialogue: DialogueControl) -> void:
	dialogue.queue_line(fight_text)


func _on_quest_quest_completed(quest: QuestInfo) -> void:
	if quest.id != QuestId.Value.PIZZA_COLLECTOR:
		return

	process_mode = Node.PROCESS_MODE_INHERIT
	visible = true
