class_name FollowCamera
extends Camera2D
## Camera that sits on its target every frame.


## Node to follow.
@export var target: Node2D


func _process(_delta: float) -> void:
	if target != null:
		position = target.position
