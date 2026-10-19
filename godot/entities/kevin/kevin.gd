extends Entity
## Kevin. Hidden until Special Pizza Collector is completed.


## Text when talked to.
@export var talk_text: String = "He says he definitley has your back"
## Text when checked.
@export var check_text: String = "Looks like he is swipping right on some app"
## Text when fought.
@export var fight_text: String = "Kevin pokes you in your eyes and runs away..."
## Text when given anything without its own response.
@export var give_item_text: String = "Kevin takes the pizza and says he hasn't eaten in weeks."


func _ready() -> void:
	super._ready()
	Quest.quest_completed.connect(_on_quest_quest_completed)
	process_mode = Node.PROCESS_MODE_DISABLED
	visible = false


func interact_talk(dialogue: DialogueControl) -> void:
	dialogue.queue_line(talk_text)


func interact_check(dialogue: DialogueControl) -> void:
	dialogue.queue_line(check_text)


func interact_fight(dialogue: DialogueControl) -> void:
	dialogue.queue_line(fight_text)


func interact_give(item: EntityInfo, dialogue: DialogueControl) -> void:
	Inventory.modify(item, -1)
	if item.id == EntityId.Value.PILE:
		dialogue.queue_line("Kevin thanks you for your charity and puts it on his head.")
	else:
		dialogue.queue_line(give_item_text)


func _on_quest_quest_completed(quest: QuestInfo) -> void:
	if quest.id != QuestId.Value.PIZZA_COLLECTOR:
		return

	process_mode = Node.PROCESS_MODE_INHERIT
	visible = true
