extends Node

func _enter_tree() -> void:
    print("yo")
    GameServices.register(GameKeys.Service.GameCanvasLayer, self)
