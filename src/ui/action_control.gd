class_name ActionControl
extends Control

signal on_talk
signal on_check
signal on_take
signal on_fight
signal on_use_item(item: GameKeys.Item)
signal on_equip_item(item: GameKeys.Item)
signal on_give_item(item: GameKeys.Item)
signal on_drop_item(item: GameKeys.Item)

@onready var action_panel: Control = $ActionPanel
@onready var talk_button: Button = $ActionPanel/Talk
@onready var check_button: Button = $ActionPanel/Check
@onready var take_button: Button = $ActionPanel/Take
@onready var fight_button: Button = $ActionPanel/Fight
@onready var bag_button: Button = $ActionPanel/Bag
@onready var cancel_button: Button = $ActionPanel/Cancel

@onready var bag_panel: Control = $BagPanel
@onready var use_button: Button = $BagPanel/Use
@onready var equip_button: Button = $BagPanel/Equip
@onready var give_button: Button = $BagPanel/Give
@onready var drop_button: Button = $BagPanel/Drop
@onready var cancel_bag_button: Button = $BagPanel/Cancel
@onready var items_itemlist: ItemList = $BagPanel/ItemList

var interactor: Interactor

func _enter_tree() -> void:
	GameServices.register(GameKeys.Service.ActionControl, self)

func _ready() -> void:
	interactor = GameServices.get_service(GameKeys.Service.Interactor)
	
	hidden.connect(_on_hidden)
	talk_button.pressed.connect(_on_talk_pressed)
	check_button.pressed.connect(_on_check_pressed)
	take_button.pressed.connect(_on_take_pressed)
	fight_button.pressed.connect(_on_fight_pressed)
	bag_button.pressed.connect(_on_bag_pressed)
	cancel_button.pressed.connect(_on_cancel_pressed)
	use_button.pressed.connect(_on_use_item_pressed)
	equip_button.pressed.connect(_on_equip_item_pressed)
	give_button.pressed.connect(_on_give_item_pressed)
	drop_button.pressed.connect(_on_drop_item_pressed)
	cancel_bag_button.pressed.connect(_on_cancel_bag_pressed)
	hide()

func _process(delta: float) -> void:
	if !visible:
		return

func _on_talk_pressed() -> void:
	hide()
	on_talk.emit()

func _on_check_pressed() -> void:
	hide()
	on_check.emit()

func _on_take_pressed() -> void:
	hide()
	on_take.emit()

func _on_fight_pressed() -> void:
	hide()
	on_fight.emit()

func _on_bag_pressed() -> void:
	hide()
	show_bag_panel()

func _on_cancel_pressed() -> void:
	hide()

func _on_use_item_pressed() -> void:
	hide()
	var selected_index:= items_itemlist.get_selected_items()[0]
	var item: GameKeys.Item = items_itemlist.get_item_metadata(selected_index) as GameKeys.Item
	on_use_item.emit(item)

func _on_equip_item_pressed() -> void:
	hide()
	var selected_index:= items_itemlist.get_selected_items()[0]
	var item: GameKeys.Item = items_itemlist.get_item_metadata(selected_index) as GameKeys.Item
	on_equip_item.emit(item)

func _on_give_item_pressed() -> void:
	hide()
	var selected_index:= items_itemlist.get_selected_items()[0]
	var item: GameKeys.Item = items_itemlist.get_item_metadata(selected_index) as GameKeys.Item
	on_give_item.emit(item)

func _on_drop_item_pressed() -> void:
	hide()
	var selected_index:= items_itemlist.get_selected_items()[0]
	var item: GameKeys.Item = items_itemlist.get_item_metadata(selected_index) as GameKeys.Item
	on_drop_item.emit(item)

func _on_cancel_bag_pressed() -> void:
	show_action_panel()

func show_action_panel() -> void:
	action_panel.process_mode = Node.PROCESS_MODE_ALWAYS
	action_panel.visible = true
	bag_panel.process_mode = Node.PROCESS_MODE_DISABLED
	bag_panel.visible = false
	show()
	talk_button.grab_focus()

func show_bag_panel() -> void:
	action_panel.process_mode = Node.PROCESS_MODE_DISABLED
	action_panel.visible = true
	bag_panel.process_mode = Node.PROCESS_MODE_ALWAYS
	bag_panel.visible = true
	_populate_bag()
	show()
	cancel_bag_button.grab_focus()

func _on_hidden() -> void:
	action_panel.process_mode = Node.PROCESS_MODE_DISABLED
	action_panel.visible = false
	bag_panel.process_mode = Node.PROCESS_MODE_DISABLED
	bag_panel.visible = false

func _populate_bag() -> void:
	items_itemlist.clear()
	for item_key in Inventory.items_amount.keys():
		var amount: int = Inventory.get_item_amount(item_key)
		var name: String = Inventory.get_item_name(item_key)
		var description: String = Inventory.get_item_description(item_key)

		if amount > 0:
			var index := items_itemlist.add_item("%s: %d" % [name, amount])
			items_itemlist.set_item_metadata(index, item_key)
			#TODO: add meta data that is the item_key
			#items_itemlist.add_item("%s: %d" % [name, amount])
