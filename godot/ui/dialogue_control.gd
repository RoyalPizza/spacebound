class_name DialogueControl
extends Control

signal _text_finished(option)

@onready var label: Label = $Label
@onready var hcontainer: HBoxContainer = $HBoxContainer
@onready var flasher: TextureRect = $TextureRect

const DEFAULT_TYPEWRITER_SPEED = 0.01
const DEFAULT_TYPEWRITER_FLASH_SPEED = 0.3

var typewriter_speed: float = DEFAULT_TYPEWRITER_SPEED
var typewriter_full_text: String
var typewriter_character_time: float
var typewriter_character_index: int
var typewriter_character_length: int
var typewriter_options_shown: bool
var typewriter_options: Array[String]
var typewriter_options_buttons: Array[Button]
var typewriter_flash_time: float = DEFAULT_TYPEWRITER_FLASH_SPEED

func _process(delta: float) -> void:
	if typewriter_character_index < typewriter_character_length:
		if typewriter_character_time < 0:
			typewriter_character_index += 1
			typewriter_character_time = typewriter_speed
			label.text = typewriter_full_text.substr(0, typewriter_character_index)
		else:
			typewriter_character_time -= delta
		
		if Input.is_action_just_pressed("ui_accept"):
			# jump the length up and let the next character tick auto show the end
			typewriter_character_index = typewriter_character_length - 1
	else:
		# if this is a dialogue with options, show options
		if !typewriter_options.is_empty() && !typewriter_options_shown:
			for child in hcontainer.get_children():
				hcontainer.remove_child(child)
				child.queue_free()
			for option in typewriter_options:
				var button: Button = Button.new()
				button.text = option
				button.pressed.connect(func(): option_pressed(option))
				hcontainer.add_child(button)
				typewriter_options_buttons.append(button)
			typewriter_options_shown = true
			typewriter_options_buttons[0].grab_focus() # use -1 for last
		elif typewriter_options.is_empty():
			typewriter_flash_time -= delta
			if typewriter_flash_time < 0.0:
				flasher.visible = !flasher.visible
				typewriter_flash_time = DEFAULT_TYPEWRITER_FLASH_SPEED
			if Input.is_action_just_pressed("ui_accept"):
				_text_finished.emit("ok")

func show_text(text: String) -> void:
	typewriter_full_text = text
	typewriter_character_time = typewriter_speed
	typewriter_character_index = 1
	typewriter_character_length = text.length()
	typewriter_options_shown = false
	typewriter_options.clear()
	typewriter_options_buttons.clear()
	flasher.visible = false
	typewriter_flash_time = DEFAULT_TYPEWRITER_FLASH_SPEED
	for child in hcontainer.get_children():
		hcontainer.remove_child(child)
		child.queue_free()
	show()
	await _text_finished

func add_text(text: String) -> void:
	typewriter_full_text += text
	typewriter_character_time = typewriter_speed
	#typewriter_character_index = 1
	typewriter_character_length += text.length()
	typewriter_options_shown = false
	typewriter_options.clear()
	typewriter_options_buttons.clear()
	flasher.visible = false
	typewriter_flash_time = DEFAULT_TYPEWRITER_FLASH_SPEED
	for child in hcontainer.get_children():
		hcontainer.remove_child(child)
		child.queue_free()
	show()
	await _text_finished


func show_text_with_options(text: String, options: Array[String]) -> String:
	typewriter_full_text = text
	typewriter_character_time = typewriter_speed
	typewriter_character_index = 1
	typewriter_character_length = text.length()
	typewriter_options_shown = false
	typewriter_options = options
	typewriter_options_buttons.clear()
	flasher.visible = false
	typewriter_flash_time = DEFAULT_TYPEWRITER_FLASH_SPEED
	for child in hcontainer.get_children():
		hcontainer.remove_child(child)
		child.queue_free()
	show()
	var result = await _text_finished
	return result

func option_pressed(option: String) -> void:
	_text_finished.emit(option)

func finish_dialogue() -> void:
	queue_free()

func set_typewriter_speed(value: float) -> void:
	typewriter_speed = value

func reset_typewriter_speed() -> void:
	typewriter_speed = DEFAULT_TYPEWRITER_SPEED

func hide_text() -> void:
	typewriter_full_text = ""
	typewriter_character_time = typewriter_speed
	typewriter_character_index = 0
	typewriter_character_length = 0
	typewriter_options_shown = false
	typewriter_options.clear()
	typewriter_options_buttons.clear()
	flasher.visible = false
	typewriter_flash_time = DEFAULT_TYPEWRITER_FLASH_SPEED
	for child in hcontainer.get_children():
		hcontainer.remove_child(child)
		child.queue_free()
	hide()