class_name HotbarControl
extends Control
## Uses a tool when its hotbar key is released.


## Emitted when the player releases the hotbar key for [param tool_info].
signal tool_used(tool_info: EntityInfo)

const ACTIONS: Array[StringName] = [&"hotbar_1", &"hotbar_2", &"hotbar_3"]
const TOOLS: Array[EntityInfo] = [
	preload("res://entities/soap/soap_info.tres"),
	preload("res://entities/hair-clippers/hair_clippers_info.tres"),
	preload("res://entities/toaster/toaster_info.tres"),
]


func _process(_delta: float) -> void:
	for i: int in ACTIONS.size():
		if Input.is_action_just_released(ACTIONS[i]):
			tool_used.emit(TOOLS[i])
			return
