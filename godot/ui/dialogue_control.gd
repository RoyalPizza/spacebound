class_name DialogueControl
extends Control
## Dialogue box with typewriter text and optional choices.
##
## Queue pages with [method queue_line] and [method queue_choice]. The box opens on its own,
## shows the pages in order, and hides when the queue is empty.


enum State {
	CLOSED,
	TYPING,
	WAITING,
	CHOOSING,
}

const CHARACTER_TIME: float = 0.01
const FLASH_TIME: float = 0.3
const MAX_OPTIONS: int = 4

var _pages: Array[DialoguePage] = []
var _page: DialoguePage
var _state: State = State.CLOSED
var _visible_characters: int = 0
var _character_time_left: float = 0.0
var _flash_time_left: float = 0.0
var _page_started_frame: int = -1
var _option_buttons: Array[Button] = []

@onready var _label: Label = $Label
@onready var _options: HBoxContainer = $HBoxContainer
@onready var _flasher: TextureRect = $TextureRect


func _ready() -> void:
	for i: int in MAX_OPTIONS:
		var button: Button = Button.new()
		button.pressed.connect(_on_option_button_pressed.bind(i))
		_options.add_child(button)
		_option_buttons.append(button)
	_close()


func _process(delta: float) -> void:
	match _state:
		State.CLOSED:
			if not _pages.is_empty():
				_start_next_page()
		State.TYPING:
			_process_typing(delta)
		State.WAITING:
			_process_waiting(delta)
		State.CHOOSING:
			pass


## Returns true while the box is showing or has pages waiting to show.
func is_open() -> bool:
	return _state != State.CLOSED or not _pages.is_empty()


## Queues a page of text.
func queue_line(text: String) -> void:
	var page: DialoguePage = DialoguePage.new()
	page.text = text
	_pages.append(page)


## Queues a page of text followed by [param options]. Calls [param on_chosen] with the pick.
func queue_choice(text: String, options: Array[String], on_chosen: Callable) -> void:
	assert(not options.is_empty() and options.size() <= MAX_OPTIONS, "Need 1 to 4 options")
	var page: DialoguePage = DialoguePage.new()
	page.text = text
	page.options = options
	page.on_chosen = on_chosen
	_pages.append(page)


func _start_next_page() -> void:
	_page = _pages.pop_front()
	_state = State.TYPING
	_page_started_frame = Engine.get_process_frames()
	_visible_characters = 0
	_character_time_left = CHARACTER_TIME
	_label.text = _page.text
	_label.visible_characters = 0
	_flasher.visible = false
	for button: Button in _option_buttons:
		button.visible = false
	show()


func _process_typing(delta: float) -> void:
	var length: int = _page.text.length()
	if _is_accept_just_pressed():
		_visible_characters = length
	else:
		_character_time_left -= delta
		while _character_time_left <= 0.0 and _visible_characters < length:
			_visible_characters += 1
			_character_time_left += CHARACTER_TIME
	_label.visible_characters = _visible_characters

	if _visible_characters < length:
		return

	if _page.options.is_empty():
		_state = State.WAITING
		_flash_time_left = FLASH_TIME
		return

	_state = State.CHOOSING
	for i: int in _option_buttons.size():
		var button: Button = _option_buttons[i]
		button.visible = i < _page.options.size()
		if button.visible:
			button.text = _page.options[i]
	_option_buttons[0].grab_focus()


func _process_waiting(delta: float) -> void:
	_flash_time_left -= delta
	if _flash_time_left <= 0.0:
		_flasher.visible = not _flasher.visible
		_flash_time_left = FLASH_TIME

	if _is_accept_just_pressed():
		_finish_page()


func _finish_page() -> void:
	if _pages.is_empty():
		_close()
	else:
		_start_next_page()


func _close() -> void:
	_page = null
	_state = State.CLOSED
	hide()


## Ignores the accept press that opened or advanced to this page.
func _is_accept_just_pressed() -> bool:
	var is_new_press: bool = Engine.get_process_frames() != _page_started_frame
	return is_new_press and Input.is_action_just_pressed("ui_accept")


func _on_option_button_pressed(index: int) -> void:
	if _state != State.CHOOSING:
		return

	var on_chosen: Callable = _page.on_chosen
	var option: String = _page.options[index]
	on_chosen.call(option)
	_finish_page()
