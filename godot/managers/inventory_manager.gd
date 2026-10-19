extends Node
## Autoload. How many of each entity the player is carrying.


var _amounts: Dictionary[EntityInfo, int] = {}


## Returns how many of [param item] the player is carrying.
func get_amount(item: EntityInfo) -> int:
	return _amounts.get(item, 0)


## Returns every item the player is carrying at least one of.
func get_items() -> Array[EntityInfo]:
	var items: Array[EntityInfo] = []
	for item: EntityInfo in _amounts:
		if _amounts[item] > 0:
			items.append(item)
	return items


## Adds [param amount] of [param item]. A negative amount removes. Never drops below 0.
func modify(item: EntityInfo, amount: int) -> void:
	_amounts[item] = maxi(get_amount(item) + amount, 0)
