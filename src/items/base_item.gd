class_name BaseItem
extends Node2D

var default_talk_text: String = ""
var default_check_text: String = ""
var default_fight_text: String = ""

var default_give_item_text: String = ""
var default_use_item_text: String = ""

@onready var animated_sprite: AnimatedSprite2D = $AnimatedSprite2D
@onready var interactable: Interactable = $Interactable

func _ready() -> void:
    interactable.on_interact_talk.connect(_on_interact_talk)
    interactable.on_interact_check.connect(_on_interact_check)
    interactable.on_interact_fight.connect(_on_interact_fight)
    interactable.on_interact_use_item.connect(_on_use_item)
    interactable.on_interact_equip_item.connect(_on_equip_item)
    interactable.on_interact_give_item.connect(_on_give_item)
    interactable.on_interact_drop_item.connect(_on_drop_item)

func _on_interact_talk() -> void:
    UI.show_simple_dialogue(talk_text)

func _on_interact_check() -> void:
    UI.show_simple_dialogue(check_text)

func _on_interact_fight() -> void:
    UI.show_simple_dialogue(fight_text)

func _on_use_item(item: GameKeys.Item) -> void:
    Inventory.modify_items(item, -1)
    UI.show_simple_dialogue(use_item_text)

func _on_equip_item(item: GameKeys.Item) -> void:
    # this is to detect when the player equips an item within the interact zone
    # there is no default interaction for this
    pass

func _on_give_item(item: GameKeys.Item) -> void:
    Inventory.modify_items(item, -1)
    UI.show_simple_dialogue(give_item_text)

func _on_drop_item(item: GameKeys.Item) -> void:
    # this is to detect when the player dropped an item within the interact zone
    # there is no default interaction for this
    pass