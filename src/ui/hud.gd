class_name HUD
extends Control

@onready var pizza_value: Label = $PizzaValue

func _process(delta: float) -> void:
	var amount: int = Inventory.get_item_amount(GameKeys.Item.Pizza)
	pizza_value.text = str(amount)
