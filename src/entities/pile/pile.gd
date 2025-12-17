class_name Pile
extends Node2D

@export var talk_text: String = "Kev.. I mean the poop agrees."
@export var check_text: String = "I think heather said she wanted a hat like this...."
@export var fight_text: String = "Why fight what you made yourself?"

@export var give_item_text: String = "The poop accepts your sacrifice"
@export var use_item_text: String = "You poop accepts your sacrifice"

@onready var animated_sprite: AnimatedSprite2D = $AnimatedSprite2D
@onready var interactable: Interactable = $Interactable

func _ready() -> void:
	interactable.on_interact_talk.connect(_on_interact_talk)
	interactable.on_interact_check.connect(_on_interact_check)
	interactable.on_interact_take.connect(_on_interact_take)
	interactable.on_interact_fight.connect(_on_interact_fight)
	interactable.on_interact_give_item.connect(_on_give_item)
	interactable.on_interact_use_item.connect(_on_use_item)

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
	Inventory.modify_items(GameKeys.EntityEnum.Pile, 1)
	queue_free()

func _on_give_item(item: GameKeys.EntityEnum) -> void:
	var dialogue_control: DialogueControl = UI.create_dialogue()
	dialogue_control.show_text(fight_text)

func _on_use_item(item: GameKeys.EntityEnum) -> void:
	var dialogue_control: DialogueControl = UI.create_dialogue()
	dialogue_control.show_text(fight_text)
