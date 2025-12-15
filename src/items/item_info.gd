class_name ItemInfo
extends Resource

@export var icon: Texture
@export var name: String
@export var description: String

@export var value: int
@export var health: int
@export var dmg: int

@export var moves: Array[MoveInfo] = []

# Basically all the info. Move names. Move data. etc.. would all be here