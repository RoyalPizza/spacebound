extends CharacterBody2D
## The player character. Moves, faces, and acts on whatever entity is in front of it.


## Text when talking with nothing in front.
@export var talk_text: String = "Talking to yourself is totally fine."
## Text when checking with nothing in front.
@export var check_text: String = "All good here."
## Text when fighting with nothing in front.
@export var fight_text: String = "You fought yourself and lost."
## Text when giving with nothing in front.
@export var give_text: String = "Who are you giving this to?"
## Movement speed in pixels per second.
@export var speed: float = 100.0
## Menu that picks actions.
@export var action_control: ActionControl
## Hotbar that uses tools.
@export var hotbar_control: HotbarControl
## Dialogue box for every action's response.
@export var dialogue_control: DialogueControl

var _direction: Direction.Value = Direction.Value.S
var _input: Vector2 = Vector2.ZERO
var _was_ui_open: bool = false

@onready var _animated_sprite: AnimatedSprite2D = $AnimatedSprite2D
@onready var _interactor: Interactor = $Interactor


func _ready() -> void:
	assert(action_control != null, "Player needs action_control")
	assert(hotbar_control != null, "Player needs hotbar_control")
	assert(dialogue_control != null, "Player needs dialogue_control")

	action_control.talk_selected.connect(_on_action_control_talk_selected)
	action_control.check_selected.connect(_on_action_control_check_selected)
	action_control.fight_selected.connect(_on_action_control_fight_selected)
	action_control.item_used.connect(_on_action_control_item_used)
	action_control.item_equipped.connect(_on_action_control_item_equipped)
	action_control.item_given.connect(_on_action_control_item_given)
	action_control.item_dropped.connect(_on_action_control_item_dropped)
	hotbar_control.tool_used.connect(_on_hotbar_control_tool_used)
	Quest.quest_completed.connect(_on_quest_quest_completed)

	_animated_sprite.play(&"default")


func _process(_delta: float) -> void:
	_input = Vector2.ZERO

	# Skip the frame UI closes on too, so the key press that closed it doesn't reopen it.
	var is_ui_open: bool = _is_ui_open()
	var was_ui_open: bool = _was_ui_open
	_was_ui_open = is_ui_open
	if is_ui_open or was_ui_open:
		return

	if Input.is_action_just_pressed("game_interact"):
		action_control.open()
		return

	_input = Input.get_vector("move_left", "move_right", "move_up", "move_down")
	if _input == Vector2.ZERO:
		return

	var direction: Direction.Value = _get_direction(_input)
	if direction != _direction:
		_direction = direction
		_animated_sprite.play(_get_animation_name(direction))
		_interactor.update_direction(direction)


func _physics_process(_delta: float) -> void:
	velocity = _input * speed
	move_and_slide()


func _is_ui_open() -> bool:
	return action_control.visible or dialogue_control.is_open()


func _get_direction(input: Vector2) -> Direction.Value:
	if input.x > 0.0:
		if input.y < 0.0:
			return Direction.Value.NE
		if input.y > 0.0:
			return Direction.Value.SE
		return Direction.Value.E

	if input.x < 0.0:
		if input.y < 0.0:
			return Direction.Value.NW
		if input.y > 0.0:
			return Direction.Value.SW
		return Direction.Value.W

	if input.y < 0.0:
		return Direction.Value.N
	return Direction.Value.S


func _get_animation_name(direction: Direction.Value) -> StringName:
	match direction:
		Direction.Value.N:
			return &"idle_n"
		Direction.Value.NE:
			return &"idle_ne"
		Direction.Value.E:
			return &"idle_e"
		Direction.Value.SE:
			return &"idle_se"
		Direction.Value.S:
			return &"idle_s"
		Direction.Value.SW:
			return &"idle_sw"
		Direction.Value.W:
			return &"idle_w"
		Direction.Value.NW:
			return &"idle_nw"
	return &"default"


func _use_item(item: EntityInfo) -> void:
	if not item.is_tool():
		dialogue_control.queue_line("You ate %s." % item.name)
		Inventory.modify(item, -1)
		return

	var entity: Entity = _interactor.get_facing_entity()
	if entity == null:
		dialogue_control.queue_line("You used %s." % item.name)
		return

	dialogue_control.queue_line("You used %s on %s." % [item.name, entity.get_entity_name()])
	entity.interact_use_tool(item, dialogue_control)


func _on_action_control_talk_selected() -> void:
	var entity: Entity = _interactor.get_facing_entity()
	if entity == null:
		dialogue_control.queue_line(talk_text)
	else:
		entity.interact_talk(dialogue_control)


func _on_action_control_check_selected() -> void:
	var entity: Entity = _interactor.get_facing_entity()
	if entity == null:
		dialogue_control.queue_line(check_text)
	else:
		entity.interact_check(dialogue_control)


func _on_action_control_fight_selected() -> void:
	var entity: Entity = _interactor.get_facing_entity()
	if entity == null:
		dialogue_control.queue_line(fight_text)
	else:
		entity.interact_fight(dialogue_control)


func _on_action_control_item_used(item: EntityInfo) -> void:
	_use_item(item)


func _on_action_control_item_equipped(_item: EntityInfo) -> void:
	# TODO: equipping is not designed yet.
	pass


func _on_action_control_item_given(item: EntityInfo) -> void:
	var entity: Entity = _interactor.get_facing_entity()
	if entity == null:
		dialogue_control.queue_line(give_text)
	else:
		entity.interact_give(item, dialogue_control)


func _on_action_control_item_dropped(_item: EntityInfo) -> void:
	# TODO: dropping should leave a sparkle item to pick back up (see docs/design.md).
	pass


func _on_hotbar_control_tool_used(tool_info: EntityInfo) -> void:
	if not _is_ui_open():
		_use_item(tool_info)


func _on_quest_quest_completed(quest: QuestInfo) -> void:
	dialogue_control.queue_line("%s Completed!" % quest.name)
