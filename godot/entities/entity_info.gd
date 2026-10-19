@icon("res://entities/entity_info_icon.tres")
class_name EntityInfo
extends Resource
## Definition of an entity: its id, display name, and bag details.


## Which entity this is. Ids at or above [constant EntityId.MIN_TOOL] are tools.
@export var id: EntityId.Value
## Icon shown in the bag.
@export var icon: Texture2D
## Display name used in dialogue and the bag.
@export var name: String
## Description shown in the bag.
@export var description: String
## Trade value.
@export var value: int = 1


## Returns true if this entity is a tool, which can be used on other entities.
func is_tool() -> bool:
	return id >= EntityId.MIN_TOOL
