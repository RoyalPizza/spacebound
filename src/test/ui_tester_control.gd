class_name UITesterControl
extends Control

@onready var interact_button: Button = $Interact
@onready var interact_two_button: Button = $Interact2
@onready var canvas_layer: CanvasLayer = $CanvasLayer
var dialogue_scene: PackedScene = preload("res://ui/dialogue_control.tscn")
var dialogue_control: DialogueControl

func _ready() -> void:
    interact_button.pressed.connect(_on_interact_pressed)
    interact_button.disabled = false

    interact_two_button.pressed.connect(_on_interact_two_pressed)
    interact_two_button.disabled = false

func _on_interact_pressed() -> void:
    # freeze game
    interact_button.disabled = true
    interact_two_button.disabled = true
    
    # ...
    dialogue_control = dialogue_scene.instantiate()
    canvas_layer.add_child(dialogue_control)
    dialogue_control.show_text_with_options("Here is some example text that is kinda long. Its two sentences, but that is okay.", ["Ok"])
    var result = await dialogue_control.text_finished
    if result == "Ok":
        dialogue_control.show_text("you chose: Ok")
        await dialogue_control.text_finished
    else:
        dialogue_control.show_text("Error Error Error!")
        await dialogue_control.text_finished
    dialogue_control.close()
    
    # do a thing
    
    # ...
    dialogue_control = dialogue_scene.instantiate()
    canvas_layer.add_child(dialogue_control)
    dialogue_control.show_text_with_options("Here is some example text that is kinda long. Its two sentences, but that is okay.", ["Yes", "No"])
    result = await dialogue_control.text_finished
    if result == "Yes":
        dialogue_control.show_text("you chose: Yes")
        await dialogue_control.text_finished
    elif result == "No":
        dialogue_control.show_text("you chose: No")
        await dialogue_control.text_finished
    else:
        dialogue_control.show_text("Error Error Error!")
        await dialogue_control.text_finished
    dialogue_control.close()

    # unfreeze game
    interact_button.disabled = false
    interact_two_button.disabled = false

func _on_interact_two_pressed() -> void:
    # freeze game
    interact_button.disabled = true
    interact_two_button.disabled = true

    # create the dialogue UI and add it to the canvas
    dialogue_control = dialogue_scene.instantiate()
    canvas_layer.add_child(dialogue_control)

    # show a series of dialogue before closing
    dialogue_control.show_text("Sentence 1")
    await dialogue_control.text_finished
    dialogue_control.set_typewriter_speed(0.1)
    dialogue_control.show_text("Here is a really realy really really slow sentence 2")
    await dialogue_control.text_finished
    dialogue_control.reset_typewriter_speed()
    dialogue_control.show_text("Sentence 3")
    await dialogue_control.text_finished

    # finish the dialogue
    dialogue_control.close()

    # unfreeze game
    interact_button.disabled = false
    interact_two_button.disabled = false