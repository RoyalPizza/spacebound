class_name GameKeysManager
extends Node

const MIN_TOOL_ID = 10000

enum Service {Interactor, Player, ActionControl, GameCanvasLayer, HotbarControl}

enum Quest
{
	PizzaCollector,
	AteTrash
}

enum EntityEnum
{
	Pizza,
	SpecialPizza,
	Trashcan,
	Kevin,
	Lies,
	Rat,
	Heather,
	Pile,
	Justin,
	Ship,
	
	Soap = MIN_TOOL_ID,
	HairClippers,
	Toaster
}

func is_tool(key: EntityEnum) -> bool:
	# TOOD: confirm if gdscript is okay treating enums this way
	return key >= MIN_TOOL_ID

func get_item_name(item: EntityEnum) -> String:
	match item:
		EntityEnum.Pizza:
			return "Pizza"
		EntityEnum.Soap:
			return "Soap"
		EntityEnum.HairClippers:
			return "Hair Clippers"
		EntityEnum.Toaster:
			return "Toaster"
		_:
			return "Something"
