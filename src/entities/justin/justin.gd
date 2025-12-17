class_name Justin
extends Node2D

@export var talk_text: String = "mmmmmmmmmkay"
@export var check_text: String = "You feel magic in the air around him"
@export var fight_text: String = "Juins guns destroy the whole universe, he restores it and says dont try that again."

@export var give_item_text: String = "uhhmm. mkay."
@export var use_item_text: String = "mmmmmmmmmmmmmmmmmmmmkay"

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
	var dialogue_control: DialogueControl = UI.create_dialogue()
	dialogue_control.show_text("You try to lift justin but the universe does not allow it.")

func _on_give_item(item: GameKeys.EntityEnum) -> void:
	if item == GameKeys.EntityEnum.Heather || item == GameKeys.EntityEnum.Kevin:
		var dialogue_control: DialogueControl = UI.create_dialogue()
		dialogue_control.show_text("No thanks.")
	else:
		Inventory.modify_items(item, -1)
		var dialogue_control: DialogueControl = UI.create_dialogue()
		dialogue_control.show_text(give_item_text)

func _on_use_item(item: GameKeys.EntityEnum) -> void:
	if item == GameKeys.EntityEnum.Heather || item == GameKeys.EntityEnum.Kevin:
		var dialogue_control: DialogueControl = UI.create_dialogue()
		dialogue_control.show_text("No thanks.")
	else:
		Inventory.modify_items(item, -1)
		var dialogue_control: DialogueControl = UI.create_dialogue()
		dialogue_control.show_text(use_item_text)

