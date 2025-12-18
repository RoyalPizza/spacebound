class_name Player
extends CharacterBody2D

@export var talk_text: String = "Talking to yourself is totally fine."
@export var check_text: String = "All good here."
@export var fight_text: String = "You fought yourself and lost."

@export var use_item_text: String = ""
@export var equip_item_text: String = ""
@export var give_item_text: String = ""
@export var drop_item_text: String = ""

var speed: float = 100.0
@onready var animated_sprite: AnimatedSprite2D = $AnimatedSprite2D
@onready var interactor: Interactor = $Interactor

var current_direction: GameKeys.Direction = GameKeys.Direction.S
var last_direction: GameKeys.Direction = GameKeys.Direction.S
var current_input: Vector2

func _enter_tree() -> void:
	GameServices.register(GameKeys.Service.Player, self)

func _ready() -> void:
	animated_sprite.play("default")

	var action_control: ActionControl = GameServices.get_service(GameKeys.Service.ActionControl)
	if action_control != null:
		action_control.on_talk.connect(_on_action_talk)
		action_control.on_check.connect(_on_action_check)
		action_control.on_fight.connect(_on_action_fight)
		#action_control.on_use_item.connect(_on_action_use_item)
		action_control.on_equip_item.connect(_on_action_equip_item)
		action_control.on_give_item.connect(_on_action_give_item)
		action_control.on_drop_item.connect(_on_action_drop_item)

	var hotbar_control: HotbarControl = GameServices.get_service(GameKeys.Service.HotbarControl)
	if hotbar_control != null:
		hotbar_control.on_use_item.connect(_on_action_use_item)

func _process(delta: float) -> void:
	# this is a temp solution for now
	if Input.is_action_just_pressed("game_interact") && !UI.ui_shown():
		var action_control: ActionControl = GameServices.get_service(GameKeys.Service.ActionControl)
		action_control.show_action_panel()
	
	_handle_input()
	if current_direction != last_direction:
		var animateion_name = get_animation_name()
		animated_sprite.play(animateion_name)
		interactor.update_direction(current_direction)
		last_direction = current_direction

func _physics_process(delta: float) -> void:
	# this is a temp solution for now
	if UI.ui_shown():
		return

	# switch to move_and_collide system from my test project.
	#var input_vector := Vector2(Input.get_action_strength("move_right") - Input.get_action_strength("move_left"), Input.get_action_strength("move_down") - Input.get_action_strength("move_up")).normalized()
	velocity = current_input * speed
	move_and_slide()

func _handle_input() -> void:
	current_input = Vector2(Input.get_action_strength("move_right") - Input.get_action_strength("move_left"), Input.get_action_strength("move_down") - Input.get_action_strength("move_up")).normalized()
	
	if current_input != Vector2.ZERO:
		if current_input.x > 0.0:
			if current_input.y < 0.0:
				current_direction = GameKeys.Direction.NE
			elif current_input.y == 0.0:
				current_direction = GameKeys.Direction.E
			else:
				current_direction = GameKeys.Direction.SE
		elif current_input.x < 0.0:
			if current_input.y < 0.0:
				current_direction = GameKeys.Direction.NW
			elif current_input.y == 0.0:
				current_direction = GameKeys.Direction.W
			else:
				current_direction = GameKeys.Direction.SW
		else:
			if current_input.y < 0.0:
				current_direction = GameKeys.Direction.N
			elif current_input.y > 0.0:
				current_direction = GameKeys.Direction.S

func get_animation_name() -> String:
	match (current_direction):
		GameKeys.Direction.N:
			return "idle_n"
		GameKeys.Direction.NE:
			return "idle_ne"
		GameKeys.Direction.E:
			return "idle_e"
		GameKeys.Direction.SE:
			return "idle_se"
		GameKeys.Direction.S:
			return "idle_s"
		GameKeys.Direction.SW:
			return "idle_sw"
		GameKeys.Direction.W:
			return "idle_w"
		GameKeys.Direction.NW:
			return "idle_nw"
		_:
			return "default"

func _on_action_talk() -> void:
	if interactor.facing_interactable == null:
		UI.show_simple_dialogue(talk_text)
	else:
		interactor.facing_interactable.interact_talk()

func _on_action_check() -> void:
	if interactor.facing_interactable == null:
		UI.show_simple_dialogue(check_text)
	else:
		interactor.facing_interactable.interact_check()

func _on_action_fight() -> void:
	if interactor.facing_interactable == null:
		UI.show_simple_dialogue(fight_text)
	else:
		interactor.facing_interactable.interact_fight()

func _on_action_use_item(item: GameKeys.EntityEnum) -> void:
	var dialogue_control: DialogueControl = UI.create_dialogue()

	if GameKeys.is_tool(item):
		if interactor.facing_interactable != null:
			var msg = "1 You used " + GameKeys.get_item_name(item) + " on " + interactor.facing_interactable.get_entity_name()
			await dialogue_control.show_text(msg)
			interactor.facing_interactable.interact_use_tool(item, dialogue_control)
		else:
			var msg = "2 You used " + GameKeys.get_item_name(item)
			await dialogue_control.show_text(msg)
	else:
		var msg = "You ate " + GameKeys.get_item_name(item)
		await dialogue_control.show_text(msg)
		Inventory.modify_items(item, -1)

func _on_action_equip_item(item: GameKeys.EntityEnum) -> void:
	pass
	# if current_interactable == null:
	# 	var dialogue_control: DialogueControl = UI.create_dialogue()
	# 	var item_name = Inventory.get_item_name(item)
	# 	dialogue_control.show_text("You are now wearing the " + item_name )
	# 	return
	# current_interactable.interact_equip_item(item)

func _on_action_give_item(item: GameKeys.EntityEnum) -> void:
	pass
	# if current_interactable == null:
	# 	var dialogue_control: DialogueControl = UI.create_dialogue()
	# 	dialogue_control.show_text("Who are you giving this too?")
	# 	return
	# current_interactable.interact_give_item(item)

func _on_action_drop_item(item: GameKeys.EntityEnum) -> void:
	pass
	# if current_interactable == null:
	# 	return
	# current_interactable.interact_drop_item(item)
