class_name UIManager
extends Node

#var action_control_visisble: bool
var canvas_layer: CanvasLayer
var dialogue_scene: PackedScene = preload("res://ui/dialogue_control.tscn")

func _enter_tree() -> void:
	pass

func _ready() -> void:
	if canvas_layer == null:
		canvas_layer = GameServices.get_service(GameKeys.Service.GameCanvasLayer)

func _process(delta: float) -> void:
	pass

func show_simple_dialogue(text: String) -> void:
	var dialogue: DialogueControl = create_dialogue()
	await dialogue.show_text(text)
	dialogue.finish_dialogue()

func create_dialogue() -> DialogueControl:
	quick_workaround()
	var instance = dialogue_scene.instantiate()
	canvas_layer.add_child(instance)
	return instance

func dialogue_shown() -> bool:
	quick_workaround()
	return canvas_layer.get_child_count() > 1

func ui_shown() -> bool:
	quick_workaround()
	if canvas_layer.get_child_count() > 1:
		return true
	var control: Control = canvas_layer.get_child(0) as Control
	if control.visible == true:
		return true
	return false

func action_panel_shown() -> bool:
	quick_workaround()
	var control: Control = canvas_layer.get_child(0) as Control
	return control.visible

func quick_workaround() -> void:
	# TODO: a nasty work around because the singleton loads before the game scene
	if canvas_layer == null:
		canvas_layer = GameServices.get_service(GameKeys.Service.GameCanvasLayer)
