class_name UITesterControl
extends Control

signal _cutscene_finished
var _cutscene_time: float = 0.0
var _cutscene_rainbow_time: float = 0.0

@onready var interact_button: Button = $Interact
@onready var interact_two_button: Button = $Interact2
@onready var canvas_layer: CanvasLayer = $CanvasLayer
@onready var color_rect: ColorRect = $ColorRect
var dialogue_scene: PackedScene = preload("res://ui/dialogue_control.tscn")
var dialogue_control: DialogueControl

func _ready() -> void:
    interact_button.pressed.connect(_on_interact_pressed)
    interact_button.disabled = false

    interact_two_button.pressed.connect(_on_interact_two_pressed)
    interact_two_button.disabled = false

    color_rect.visible = false

func _process(delta: float) -> void:
    if _cutscene_time > 0.0:
        color_rect.visible = true
        _cutscene_time -= delta
        _cutscene_rainbow_time += delta * 0.5
        var hue: float = _cutscene_rainbow_time - int(_cutscene_rainbow_time)
        color_rect.modulate = Color.from_hsv(hue, 1.0, 1.0)
    elif _cutscene_time <= 0.0:
        _cutscene_time = 0.0
        color_rect.visible = false
        _cutscene_finished.emit()

func _on_interact_pressed() -> void:
    _ui_manager_freeze_game()
    dialogue_control = _ui_manager_create_dialogue()

    # ...
    var result = await dialogue_control.show_text_with_options("Here is some example text that is kinda long. Its two sentences, but that is okay.", ["Ok"])
    if result == "Ok":
        await dialogue_control.show_text("you chose: Ok")
    else:
        await dialogue_control.show_text("Error Error Error!")
    dialogue_control.hide_text()
    
    # do a cutscene
    _cutscene_time = 5.0
    await _cutscene_finished
    
    # ...
    result = await dialogue_control.show_text_with_options("Here is some example text that is kinda long. Its two sentences, but that is okay.", ["Yes", "No"])
    if result == "Yes":
        await dialogue_control.show_text("you chose: Yes")
    elif result == "No":
        await dialogue_control.show_text("you chose: No")
    else:
        await dialogue_control.show_text("Error Error Error!")
    dialogue_control.finish_dialogue()

    _ui_manager_unfreeze_game()

func _on_interact_two_pressed() -> void:
    _ui_manager_freeze_game()
    dialogue_control = _ui_manager_create_dialogue()

    # show a series of dialogue before closing
    await dialogue_control.show_text("Sentence 1")
    dialogue_control.set_typewriter_speed(0.1)
    await dialogue_control.show_text("Here is a really realy really really slow sentence 2")
    dialogue_control.reset_typewriter_speed()
    await dialogue_control.show_text("Sentence 3")

    dialogue_control.finish_dialogue()
    _ui_manager_unfreeze_game()

# the _ui_manager functions simulate what would happen in the ui manager in the main game
func _ui_manager_create_dialogue() -> DialogueControl:
    dialogue_control = dialogue_scene.instantiate()
    canvas_layer.add_child(dialogue_control)
    return dialogue_control

func _ui_manager_freeze_game() -> void:
    interact_button.disabled = true
    interact_two_button.disabled = true

func _ui_manager_unfreeze_game() -> void:
    interact_button.disabled = false
    interact_two_button.disabled = false