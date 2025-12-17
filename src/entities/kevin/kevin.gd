class_name Kevin
extends Node2D

@export var talk_text: String = "He says he definitley has your back"
@export var check_text: String = "Looks like he is swipping right on some app"
@export var fight_text: String = "Kevin pokes you in your eyes and runs away..."

@export var give_item_text: String = "Kevin takes the pizza and says he hasn't eaten in weeks."
@export var use_item_text: String = "You slap Kevin with the Pizza"

@onready var animated_sprite: AnimatedSprite2D = $AnimatedSprite2D
@onready var interactable: Interactable = $Interactable

func _ready() -> void:
	interactable.on_interact_talk.connect(_on_interact_talk)
	interactable.on_interact_check.connect(_on_interact_check)
	interactable.on_interact_take.connect(_on_interact_take)
	interactable.on_interact_fight.connect(_on_interact_fight)
	interactable.on_interact_give_item.connect(_on_give_item)
	interactable.on_interact_use_item.connect(_on_use_item)
	Quest.quest_completed.connect(_on_quest_completed)
	process_mode = Node.PROCESS_MODE_DISABLED
	visible = false

func _on_interact_talk() -> void:
	var dialogue_control: DialogueControl = UI.create_dialogue()
	dialogue_control.show_text(talk_text)

func _on_interact_check() -> void:
	var dialogue_control: DialogueControl = UI.create_dialogue()
	dialogue_control.show_text(check_text)

func _on_interact_fight() -> void:
	var dialogue_control: DialogueControl = UI.create_dialogue()
	dialogue_control.show_text(fight_text)

func _on_interact_take() -> void:
	Inventory.modify_items(GameKeys.EntityEnum.Lies, 1000)
	Inventory.modify_items(GameKeys.EntityEnum.Kevin, 1)
	queue_free()

func _on_give_item(item: GameKeys.EntityEnum) -> void:
	Inventory.modify_items(item, -1)
	if item == GameKeys.EntityEnum.Pile:
		var dialogue_control: DialogueControl = UI.create_dialogue()
		dialogue_control.show_text("Kevin thanks you for your charity and puts it on his head.")
	else:
		var dialogue_control: DialogueControl = UI.create_dialogue()
		dialogue_control.show_text(give_item_text)

func _on_use_item(item: GameKeys.EntityEnum) -> void:
	Inventory.modify_items(item, -1)
	if item == GameKeys.EntityEnum.Pile:
		var dialogue_control: DialogueControl = UI.create_dialogue()
		dialogue_control.show_text("Cannot use item on something of the same type.")
	else:
		var dialogue_control: DialogueControl = UI.create_dialogue()
		dialogue_control.show_text(use_item_text)

func _on_quest_completed(quest: GameKeys.Quest) -> void:
	if quest != GameKeys.Quest.PizzaCollector:
		return
	process_mode = Node.PROCESS_MODE_ALWAYS
	visible = true

