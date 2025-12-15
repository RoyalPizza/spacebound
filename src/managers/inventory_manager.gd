class_name  InventoryManager
extends Node

var tools_unlocked: Dictionary[GameKeys.Tool, bool]
var tools_name: Dictionary[GameKeys.Tool, String]
var tools_description: Dictionary[GameKeys.Tool, String]

var items_amount: Dictionary[GameKeys.Item, int]
var items_name: Dictionary[GameKeys.Item, String]
var items_description: Dictionary[GameKeys.Item, String]

func _enter_tree() -> void:
    _setup_inventory()

func get_item_amount(item: GameKeys.Item) -> int:
    return items_amount.get(item, 0)

func get_item_name(item: GameKeys.Item) -> String:
    return items_name.get(item, "Invalid")

func get_item_description(item: GameKeys.Item) -> String:
    return items_description.get(item, "Invalid")

func modify_items(item: GameKeys.Item, amount: int) -> void:
    var current_amount = items_amount.get(item, 0)
    current_amount += amount
    current_amount = clamp(current_amount, 0, current_amount)
    items_amount[item] = current_amount

func _setup_inventory() -> void:
    items_amount[GameKeys.Item.Pizza] = 0
    items_name[GameKeys.Item.Pizza] = "Pizza"
    items_description[GameKeys.Item.Pizza] = "Healhy and tasty!"
    
    items_amount[GameKeys.Item.SpecialPizza] = 0
    items_name[GameKeys.Item.SpecialPizza] = "Special Pizza"
    items_description[GameKeys.Item.SpecialPizza] = "The only thing to defeat one punch man."

    items_amount[GameKeys.Item.Trashcan] = 0
    items_name[GameKeys.Item.Trashcan] = "Trash Can"
    items_description[GameKeys.Item.Trashcan] = "Main supplier for McDonalds"

    items_amount[GameKeys.Item.Kevin] = 0
    items_name[GameKeys.Item.Kevin] = "Kevin"
    items_description[GameKeys.Item.Kevin] = "Main supplier for McDonalds"

    items_amount[GameKeys.Item.Lies] = 0
    items_name[GameKeys.Item.Lies] = "Lies"
    items_description[GameKeys.Item.Lies] = "I am here to help."

    items_amount[GameKeys.Item.Rat] = 0
    items_name[GameKeys.Item.Rat] = "Rat"
    items_description[GameKeys.Item.Rat] = ""

    items_amount[GameKeys.Item.Heather] = 0
    items_name[GameKeys.Item.Heather] = "Heather"
    items_description[GameKeys.Item.Heather] = "I am here to help"

    items_amount[GameKeys.Item.Poop] = 0
    items_name[GameKeys.Item.Poop] = "Poop"
    items_description[GameKeys.Item.Poop] = "I hear that some people love to wear it"

    items_amount[GameKeys.Item.Justin] = 0
    items_name[GameKeys.Item.Justin] = "Justin"
    items_description[GameKeys.Item.Justin] = "The wizzard"