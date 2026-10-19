class_name Entity
extends Node2D
## Base for everything the player can act on. Each entity script overrides the interact_
## methods it responds to. The rest fall back to the default text here.


const DEFAULT_TALK_TEXT: String = "Default Talk Text"
const DEFAULT_CHECK_TEXT: String = "Default Check Text"
const DEFAULT_FIGHT_TEXT: String = "Fight Not Programmed"
const DEFAULT_USE_TOOL_TEXT: String = "Default Use Tool Text"
const DEFAULT_GIVE_TEXT: String = "They don't want it."

## What this entity is.
@export var entity_info: EntityInfo


func _ready() -> void:
	assert(entity_info != null, "%s needs entity_info" % name)


## Called when the player talks to this entity.
func interact_talk(dialogue: DialogueControl) -> void:
	dialogue.queue_line(DEFAULT_TALK_TEXT)


## Called when the player checks this entity.
func interact_check(dialogue: DialogueControl) -> void:
	dialogue.queue_line(DEFAULT_CHECK_TEXT)


## Called when the player fights this entity.
func interact_fight(dialogue: DialogueControl) -> void:
	dialogue.queue_line(DEFAULT_FIGHT_TEXT)


## Called when the player uses [param tool_info] on this entity.
func interact_use_tool(_tool_info: EntityInfo, dialogue: DialogueControl) -> void:
	dialogue.queue_line(DEFAULT_USE_TOOL_TEXT)


## Called when the player gives [param item] to this entity.
func interact_give(_item: EntityInfo, dialogue: DialogueControl) -> void:
	dialogue.queue_line(DEFAULT_GIVE_TEXT)


## Returns this entity's display name.
func get_entity_name() -> String:
	return entity_info.name


## Returns the path from the scene root down to this entity, e.g. "Items/pizza5".
func get_entity_path() -> String:
	var scene_root: Node = self
	while scene_root.owner != null:
		scene_root = scene_root.owner
	return str(scene_root.get_path_to(self))
