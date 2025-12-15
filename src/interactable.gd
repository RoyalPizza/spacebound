class_name Interactable
extends Node2D

@onready var interaction_area: Area2D = $Area2D

signal on_interact_talk
signal on_interact_check
signal on_interact_take
signal on_interact_fight
signal on_interact_use_item(item: GameKeys.Item)
signal on_interact_equip_item(item: GameKeys.Item)
signal on_interact_give_item(item: GameKeys.Item)
signal on_interact_drop_item(item: GameKeys.Item)

func interact_talk() -> void:
	on_interact_talk.emit()

func interact_check() -> void:
	on_interact_check.emit()

func interact_take() -> void:
	on_interact_take.emit()

func interact_fight() -> void:
	on_interact_fight.emit()

func interact_use_item(item: GameKeys.Item) -> void:
	on_interact_use_item.emit(item)

func interact_equip_item(item: GameKeys.Item) -> void:
	on_interact_equip_item.emit(item)

func interact_give_item(item: GameKeys.Item) -> void:
	on_interact_give_item.emit(item)

func interact_drop_item(item: GameKeys.Item) -> void:
	on_interact_drop_item.emit(item)