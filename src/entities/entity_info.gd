@icon("res://entities/entity_info_icon.tres")
class_name EntityInfo
extends Resource

@export var id: GameKeys.EntityEnum
@export var icon: Texture
@export var name: String
@export var description: String
@export var value: int = 1

func is_tool() -> bool:
	return id >= GameKeys.MIN_TOOL_ID