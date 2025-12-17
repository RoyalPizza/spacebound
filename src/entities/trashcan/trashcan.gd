class_name Trashcan
extends Node2D

@export var talk_text: String = "The trashcan agrees...."
@export var check_text: String = "This pizza smells... cheesy...."
@export var fight_text: String = "Trash cans are indestructable."

@onready var animated_sprite: AnimatedSprite2D = $AnimatedSprite2D
@onready var interactable: Interactable = $Interactable

func _ready() -> void:
	interactable.on_interact_talk.connect(_on_interact_talk)
	interactable.on_interact_check.connect(_on_interact_check)
	interactable.on_interact_take.connect(_on_interact_take)
	interactable.on_interact_fight.connect(_on_interact_fight)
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
	Inventory.modify_items(GameKeys.EntityEnum.Pizza, 1000)
	Inventory.modify_items(GameKeys.EntityEnum.Trashcan, 1)
	queue_free()

func _on_quest_completed(quest: GameKeys.Quest) -> void:
	if quest != GameKeys.Quest.PizzaCollector:
		return
	process_mode = Node.PROCESS_MODE_ALWAYS
	visible = true
