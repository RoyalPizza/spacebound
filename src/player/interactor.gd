class_name Interactor
extends Node2D

@export var talk_text: String = "Talking to yourself is totally fine."
@export var check_text: String = "All good here."
@export var take_text: String = "You took a deep breath."
@export var fight_text: String = "You fought yourself and lost."

@export var use_item_text: String = ""
@export var equip_item_text: String = ""
@export var give_item_text: String = ""
@export var drop_item_text: String = ""

@onready var interactor_area: Area2D = $Area2D

var current_interactable: Interactable

func _enter_tree() -> void:
	GameServices.register(GameKeys.Service.Interactor, self)

func _ready() -> void:
	interactor_area.area_entered.connect(_on_area_entered)
	interactor_area.area_exited.connect(_on_area_exited)
	interactor_area.body_entered.connect(_on_body_entered)
	interactor_area.body_exited.connect(_on_body_exited)
	
	var action_control: ActionControl = GameServices.get_service(GameKeys.Service.ActionControl)
	if action_control == null:
		return
	action_control.on_talk.connect(_on_action_talk)
	action_control.on_check.connect(_on_action_check)
	action_control.on_take.connect(_on_action_take)
	action_control.on_fight.connect(_on_action_fight)
	action_control.on_use_item.connect(_on_action_use_item)
	action_control.on_equip_item.connect(_on_action_equip_item)
	action_control.on_give_item.connect(_on_action_give_item)
	action_control.on_drop_item.connect(_on_action_drop_item)
	

func _process(delta: float) -> void:
	pass

func _on_area_entered(area: Area2D) -> void:
	if area.get_parent() is Interactable:
		current_interactable = area.get_parent() as Interactable

func _on_area_exited(area: Area2D) -> void:
	if area.get_parent() == current_interactable:
		current_interactable = null

func _on_body_entered(body: Node2D) -> void:
	pass

func _on_body_exited(body: Node2D) -> void:
	pass

func _on_action_talk() -> void:
	if current_interactable == null:
		var dialogue_control: DialogueControl = UI.create_dialogue()
		dialogue_control.show_text(talk_text)
		return
	current_interactable.interact_talk()

func _on_action_check() -> void:
	if current_interactable == null:
		var dialogue_control: DialogueControl = UI.create_dialogue()
		dialogue_control.show_text(check_text)
		return
	current_interactable.interact_check()

func _on_action_take() -> void:
	if current_interactable == null:
		var dialogue_control: DialogueControl = UI.create_dialogue()
		dialogue_control.show_text(take_text)
		return
	current_interactable.interact_take()

func _on_action_fight() -> void:
	if current_interactable == null:
		var dialogue_control: DialogueControl = UI.create_dialogue()
		dialogue_control.show_text(fight_text)
		return
	current_interactable.interact_fight()

func _on_action_use_item(item: GameKeys.Item) -> void:
	if current_interactable == null:
		Inventory.modify_items(item, -1)
		var dialogue_control: DialogueControl = UI.create_dialogue()
		dialogue_control.show_text("You ate it....")
		return
	current_interactable.interact_use_item(item)

func _on_action_equip_item(item: GameKeys.Item) -> void:
	if current_interactable == null:
		var dialogue_control: DialogueControl = UI.create_dialogue()
		var item_name = Inventory.get_item_name(item)
		dialogue_control.show_text("You are now wearing the " + item_name )
		return
	current_interactable.interact_equip_item(item)

func _on_action_give_item(item: GameKeys.Item) -> void:
	if current_interactable == null:
		var dialogue_control: DialogueControl = UI.create_dialogue()
		dialogue_control.show_text("Who are you giving this too?")
		return
	current_interactable.interact_give_item(item)

func _on_action_drop_item(item: GameKeys.Item) -> void:
	if current_interactable == null:
		return
	current_interactable.interact_drop_item(item)