class_name GameKeysManager
extends Node

const MIN_TOOL_ID = 10000

enum Service {Interactor, Player, ActionControl, GameCanvasLayer, HotbarControl}

enum Direction {N, NE, E, SE, S, SW, W, NW}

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