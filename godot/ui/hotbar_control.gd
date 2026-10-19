class_name HotbarControl
extends Control

signal on_use_item(item: GameKeys.EntityEnum)

func _enter_tree() -> void:
    GameServices.register(GameKeys.Service.HotbarControl, self)

func _process(delta: float) -> void:
    if Input.is_action_just_released("hotbar_1"):
        _on_use_item_pressed(GameKeys.EntityEnum.Soap)
    elif Input.is_action_just_released("hotbar_2"):
        _on_use_item_pressed(GameKeys.EntityEnum.HairClippers)
    elif Input.is_action_just_released("hotbar_3"):
        _on_use_item_pressed(GameKeys.EntityEnum.Toaster)

func _on_use_item_pressed(item: GameKeys.EntityEnum) -> void:
    on_use_item.emit(item)