class_name Player
extends CharacterBody2D

var speed: float = 100.0
@onready var animated_sprite: AnimatedSprite2D = $AnimatedSprite2D

func _enter_tree() -> void:
	GameServices.register(GameKeys.Service.Player, self)

func _ready() -> void:
	animated_sprite.play("default")

func _process(delta: float) -> void:
	# this is a temp solution for now
	if Input.is_action_just_pressed("game_interact") && !UI.ui_shown():
		var action_control: ActionControl = GameServices.get_service(GameKeys.Service.ActionControl)
		action_control.show_action_panel()

func _physics_process(delta: float) -> void:
	# this is a temp solution for now
	if UI.ui_shown():
		return

	# switch to move_and_collide system from my test project.
	var input_vector := Vector2(Input.get_action_strength("move_right") - Input.get_action_strength("move_left"), Input.get_action_strength("move_down") - Input.get_action_strength("move_up")).normalized()
	velocity = input_vector * speed
	move_and_slide()
