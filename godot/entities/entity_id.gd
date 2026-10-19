class_name EntityId
extends RefCounted
## Ids for every entity in the game. Ids at or above [constant MIN_TOOL] are tools.


enum Value {
	PIZZA,
	SPECIAL_PIZZA,
	TRASHCAN,
	KEVIN,
	RAT,
	HEATHER,
	PILE,
	JUSTIN,
	SHIP,
	SOAP = 10000,
	HAIR_CLIPPERS,
	TOASTER,
}

const MIN_TOOL: int = Value.SOAP
