extends Control
## Shows how many pizzas the player is carrying.


const PIZZA_INFO: EntityInfo = preload("res://entities/pizza/pizza_info.tres")

var _shown_amount: int = -1

@onready var _pizza_value: Label = $PizzaValue


func _process(_delta: float) -> void:
	var amount: int = Inventory.get_amount(PIZZA_INFO)
	if amount == _shown_amount:
		return

	_shown_amount = amount
	_pizza_value.text = str(amount)
