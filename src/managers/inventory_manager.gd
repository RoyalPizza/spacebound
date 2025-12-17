class_name  InventoryManager
extends Node

var items_amount: Dictionary[GameKeys.EntityEnum, int]
var items_name: Dictionary[GameKeys.EntityEnum, String]
var items_description: Dictionary[GameKeys.EntityEnum, String]

func _enter_tree() -> void:
    _setup_inventory()

func get_item_amount(item: GameKeys.EntityEnum) -> int:
    return items_amount.get(item, 0)

func get_item_name(item: GameKeys.EntityEnum) -> String:
    return items_name.get(item, "Invalid")

func get_item_description(item: GameKeys.EntityEnum) -> String:
    return items_description.get(item, "Invalid")

func modify_items(item: GameKeys.EntityEnum, amount: int) -> void:
    var current_amount = items_amount.get(item, 0)
    current_amount += amount
    current_amount = clamp(current_amount, 0, current_amount)
    items_amount[item] = current_amount

func _setup_inventory() -> void:
    items_amount[GameKeys.EntityEnum.Pizza] = 0
    items_name[GameKeys.EntityEnum.Pizza] = "Pizza"
    items_description[GameKeys.EntityEnum.Pizza] = "Healhy and tasty!"
    
    items_amount[GameKeys.EntityEnum.SpecialPizza] = 0
    items_name[GameKeys.EntityEnum.SpecialPizza] = "Special Pizza"
    items_description[GameKeys.EntityEnum.SpecialPizza] = "The only thing to defeat one punch man."

    items_amount[GameKeys.EntityEnum.Trashcan] = 0
    items_name[GameKeys.EntityEnum.Trashcan] = "Trash Can"
    items_description[GameKeys.EntityEnum.Trashcan] = "Main supplier for McDonalds"

    items_amount[GameKeys.EntityEnum.Kevin] = 0
    items_name[GameKeys.EntityEnum.Kevin] = "Kevin"
    items_description[GameKeys.EntityEnum.Kevin] = "Main supplier for McDonalds"

    items_amount[GameKeys.EntityEnum.Lies] = 0
    items_name[GameKeys.EntityEnum.Lies] = "Lies"
    items_description[GameKeys.EntityEnum.Lies] = "I am here to help."

    items_amount[GameKeys.EntityEnum.Rat] = 0
    items_name[GameKeys.EntityEnum.Rat] = "Rat"
    items_description[GameKeys.EntityEnum.Rat] = ""

    items_amount[GameKeys.EntityEnum.Heather] = 0
    items_name[GameKeys.EntityEnum.Heather] = "Heather"
    items_description[GameKeys.EntityEnum.Heather] = "I am here to help"

    items_amount[GameKeys.EntityEnum.Pile] = 0
    items_name[GameKeys.EntityEnum.Pile] = "Pile"
    items_description[GameKeys.EntityEnum.Pile] = "I hear that some people love to wear it"

    items_amount[GameKeys.EntityEnum.Justin] = 0
    items_name[GameKeys.EntityEnum.Justin] = "Justin"
    items_description[GameKeys.EntityEnum.Justin] = "The wizzard"