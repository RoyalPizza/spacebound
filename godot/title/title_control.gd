extends Control
## Title screen. Play starts the game.


const GAME_SCENE: String = "uid://0phyndu5oquj"

@onready var _play_button: Button = $Play


func _ready() -> void:
	_play_button.pressed.connect(_on_play_button_pressed)


func _on_play_button_pressed() -> void:
	get_tree().change_scene_to_file(GAME_SCENE)
