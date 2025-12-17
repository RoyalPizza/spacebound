class_name ItemsManager
extends Node

var item_db: EntityDB = preload("res://items/EntityDB.tres")

func get_item_info(item_key: GameKeys.EntityEnum) -> EntityInfo:
    for item in item_db.items:
        if item.id == item_key:
            return item
    push_error("requested item info for " + str(item_key) + " but it does not exist.")
    return null