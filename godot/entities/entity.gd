## The base type of all items, characters, etc... in the game.
class_name Entity
extends Node2D

const _DEFAULT_TALK_TEXT: String = "Default Talk Text"
const _DEFAULT_CHECK_TEXT: String = "Default Check Text"
const _DEFAULT_FIGHT_TEXT: String = "Fight Not Programmed"
const _DEFAULT_USE_ITEM_TEXT: String = "Default Use Item Text"

@export var entity_info: EntityInfo
@onready var animated_sprite: AnimatedSprite2D = $AnimatedSprite2D

func _ready() -> void:
    pass

func interact_talk() -> void:
    await UI.show_simple_dialogue(_DEFAULT_TALK_TEXT)

func interact_check() -> void:
    await UI.show_simple_dialogue(_DEFAULT_CHECK_TEXT)

func interact_fight() -> void:
    await UI.show_simple_dialogue(_DEFAULT_FIGHT_TEXT)

func interact_use_tool(item: GameKeys.EntityEnum, dialgoue_control: DialogueControl) -> void:
    await dialgoue_control.show_text(_DEFAULT_USE_ITEM_TEXT)
    dialgoue_control.finish_dialogue()

func get_entity_id() -> GameKeys.EntityEnum:
    return entity_info.id

func get_entity_name() -> String:
    return entity_info.name

func get_entity_path() -> String:
    # this will return the path to the entity from the world scene down. (ex. world/items/pizza5)
    var scene_root = self
    var path: NodePath
    while scene_root.get_owner():
        scene_root = scene_root.get_owner()
    path = scene_root.get_path_to(self)
    return str(path)