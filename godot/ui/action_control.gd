class_name ActionControl
extends Control
## Action menu (talk, check, fight, bag) and the bag menu (use, equip, give, drop).


## Emitted when the player picks Talk.
signal talk_selected
## Emitted when the player picks Check.
signal check_selected
## Emitted when the player picks Fight.
signal fight_selected
## Emitted when the player uses [param item] from the bag.
signal item_used(item: EntityInfo)
## Emitted when the player equips [param item] from the bag.
signal item_equipped(item: EntityInfo)
## Emitted when the player gives [param item] from the bag.
signal item_given(item: EntityInfo)
## Emitted when the player drops [param item] from the bag.
signal item_dropped(item: EntityInfo)

@onready var _action_panel: Control = $ActionPanel
@onready var _talk_button: Button = %TalkButton
@onready var _check_button: Button = %CheckButton
@onready var _fight_button: Button = %FightButton
@onready var _bag_button: Button = %BagButton
@onready var _cancel_button: Button = %CancelButton
@onready var _bag_panel: Control = $BagPanel
@onready var _use_button: Button = %UseButton
@onready var _equip_button: Button = %EquipButton
@onready var _give_button: Button = %GiveButton
@onready var _drop_button: Button = %DropButton
@onready var _bag_cancel_button: Button = %BagCancelButton
@onready var _item_list: ItemList = %ItemList


func _ready() -> void:
	_talk_button.pressed.connect(_on_talk_button_pressed)
	_check_button.pressed.connect(_on_check_button_pressed)
	_fight_button.pressed.connect(_on_fight_button_pressed)
	_bag_button.pressed.connect(_on_bag_button_pressed)
	_cancel_button.pressed.connect(_on_cancel_button_pressed)
	_use_button.pressed.connect(_on_use_button_pressed)
	_equip_button.pressed.connect(_on_equip_button_pressed)
	_give_button.pressed.connect(_on_give_button_pressed)
	_drop_button.pressed.connect(_on_drop_button_pressed)
	_bag_cancel_button.pressed.connect(_on_bag_cancel_button_pressed)
	close()


## Shows the action menu.
func open() -> void:
	_set_panel_active(_action_panel, true)
	_set_panel_active(_bag_panel, false)
	show()
	_talk_button.grab_focus()


## Hides both menus.
func close() -> void:
	_set_panel_active(_action_panel, false)
	_set_panel_active(_bag_panel, false)
	hide()


func _open_bag() -> void:
	_set_panel_active(_action_panel, false)
	_action_panel.visible = true
	_set_panel_active(_bag_panel, true)
	_populate_bag()
	show()
	_bag_cancel_button.grab_focus()


func _set_panel_active(panel: Control, is_active: bool) -> void:
	panel.visible = is_active
	panel.process_mode = Node.PROCESS_MODE_ALWAYS if is_active else Node.PROCESS_MODE_DISABLED


func _populate_bag() -> void:
	_item_list.clear()
	for item: EntityInfo in Inventory.get_items():
		var index: int = _item_list.add_item("%s: %d" % [item.name, Inventory.get_amount(item)])
		_item_list.set_item_metadata(index, item)


## Returns the selected bag item, or null if nothing is selected.
func _get_selected_item() -> EntityInfo:
	var selected: PackedInt32Array = _item_list.get_selected_items()
	if selected.is_empty():
		return null

	var item: EntityInfo = _item_list.get_item_metadata(selected[0])
	return item


func _on_talk_button_pressed() -> void:
	close()
	talk_selected.emit()


func _on_check_button_pressed() -> void:
	close()
	check_selected.emit()


func _on_fight_button_pressed() -> void:
	close()
	fight_selected.emit()


func _on_bag_button_pressed() -> void:
	_open_bag()


func _on_cancel_button_pressed() -> void:
	close()


func _on_use_button_pressed() -> void:
	var item: EntityInfo = _get_selected_item()
	if item == null:
		return

	close()
	item_used.emit(item)


func _on_equip_button_pressed() -> void:
	var item: EntityInfo = _get_selected_item()
	if item == null:
		return

	close()
	item_equipped.emit(item)


func _on_give_button_pressed() -> void:
	var item: EntityInfo = _get_selected_item()
	if item == null:
		return

	close()
	item_given.emit(item)


func _on_drop_button_pressed() -> void:
	var item: EntityInfo = _get_selected_item()
	if item == null:
		return

	close()
	item_dropped.emit(item)


func _on_bag_cancel_button_pressed() -> void:
	open()
