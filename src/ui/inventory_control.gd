class_name InventoryControl
extends Control

#TODO: add support for closing on ui_cancel

@onready var close_button: Button = $Close
@onready var pizza_value: Label = $PizzaValue

func _ready() -> void:
    close_button.pressed.connect(_on_close_pressed)

func _process(delta: float) -> void:
    pizza_value.text = str(Inventory.get_pizza())

func _on_close_pressed() -> void:
    pass