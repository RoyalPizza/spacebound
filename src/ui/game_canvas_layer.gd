extends Node

func _enter_tree() -> void:
    GameServices.register(GameKeys.Service.GameCanvasLayer, self)
