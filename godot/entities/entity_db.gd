extends Node

@export var entities: Array[EntityInfo]

func get_entity(id: GameKeys.EntityEnum) -> EntityInfo:
    for entity in entities:
        if entity.id == id:
            return entity
    
    push_error("requested entity info for " + str(id) + " but it does not exist.")
    return null

func _enter_tree() -> void:
    # we have to hardcode the preloading of assets for nwo. Maybe we can do a dir walk? But for now, this just works even though it kinda sucks.
    # the reason is because I dont see a function that can walk each file under the folder "entities" and check for a file type. I would have to do a file name like "any file with info under entity". Thats just a theory though.
    entities.append(preload("res://entities/pizza/pizza_info.tres"))