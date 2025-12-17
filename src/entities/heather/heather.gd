class_name Heather
extends Node2D

@export var talk_text: String = "She glares at you and makes you feel very welcome."
@export var check_text: String = "You dont know what it is, but its really suddently freezing."
@export var fight_text: String = "You tright to punch her, but she robs ou and runs away."

@export var give_item_text: String = "Heather takes it and doesnt say thank you"
@export var use_item_text: String = "Heather snorts like a wild hog"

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
	Inventory.modify_items(GameKeys.EntityEnum.Heather, 1)
	Inventory.modify_items(GameKeys.EntityEnum.Pizza, -1)
	queue_free()

func _on_give_item(item: GameKeys.EntityEnum) -> void:
	Inventory.modify_items(item, -1)
	if item == GameKeys.EntityEnum.Pile:
		var dialogue_control: DialogueControl = UI.create_dialogue()
		dialogue_control.show_text("Heather glares at you...")
	elif item == GameKeys.EntityEnum.Kevin:
		var dialogue_control: DialogueControl = UI.create_dialogue()
		dialogue_control.show_text("Heather is married so sh... wait. Nevermind...")
	else:
		var dialogue_control: DialogueControl = UI.create_dialogue()
		dialogue_control.show_text(give_item_text)

func _on_use_item(item: GameKeys.EntityEnum) -> void:
	Inventory.modify_items(item, -1)
	if item == GameKeys.EntityEnum.Pile:
		var dialogue_control: DialogueControl = UI.create_dialogue()
		dialogue_control.show_text("Cannot use item on something of the same type.")
	elif item == GameKeys.EntityEnum.Kevin:
		var dialogue_control: DialogueControl = UI.create_dialogue()
		dialogue_control.show_text("... The scene you are seeing frightens you.")
	else:
		var dialogue_control: DialogueControl = UI.create_dialogue()
		dialogue_control.show_text(use_item_text)








# func _on_use_item(item: GameKeys.Item) -> void:
# 	Inventory.modify_items(item, -1)
# 	if item == GameKeys.Item.Pile:
# 		dialogue_control.show_text("Cannot use item on something of the same type.")
# 	elif item == GameKeys.Item.Kevin:
# 		dialogue_control.show_text("... The scene you are seeing frightens you.")
# 	elif item == GameKeys.Item.Justin:
# 		## spawn a magical particle
# 		## play a sound effect
# 		## zoom in camera
# 		## heather shakes in fear
# 		dialogue_control.show_text("... The scene you are seeing frightens you.")
# 	else:
# 		dialogue_control.show_text(use_item_text)
