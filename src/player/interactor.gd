## A node detecting interactable objects and holding references to them
class_name Interactor
extends Node2D

@onready var interactor_area: Area2D = $Area2D
@onready var interactor_raycast: RayCast2D = $RayCast2D

var facing_interactable: Entity
var nearby_interactables: Array[Entity]

func _enter_tree() -> void:
	GameServices.register(GameKeys.Service.Interactor, self)

func _ready() -> void:
	interactor_area.area_entered.connect(_on_area_entered)
	interactor_area.area_exited.connect(_on_area_exited)
	interactor_area.body_entered.connect(_on_body_entered)
	interactor_area.body_exited.connect(_on_body_exited)

func _process(delta: float) -> void:
	pass

func _physics_process(delta: float) -> void:
	if interactor_raycast.is_colliding():
		var raycast_collider = interactor_raycast.get_collider()
		if raycast_collider is Node2D:
			var raycast_collider_node: Node2D = raycast_collider as Node2D
			if raycast_collider_node.get_parent() is Entity:
				facing_interactable = raycast_collider_node.get_parent() as Entity


func _on_area_entered(area: Area2D) -> void:
	if area.get_parent() is Entity:
		var interactable = area.get_parent() as Entity
		nearby_interactables.append(interactable)

func _on_area_exited(area: Area2D) -> void:
	if area.get_parent() is Entity:
		var interactable = area.get_parent() as Entity
		nearby_interactables.erase(interactable)

func _on_body_entered(body: Node2D) -> void:
	pass

func _on_body_exited(body: Node2D) -> void:
	pass

func update_direction(direction: GameKeys.Direction) -> void:
	match direction:
		GameKeys.Direction.S:
			interactor_raycast.rotation_degrees = 0
		GameKeys.Direction.SW:
			interactor_raycast.rotation_degrees = 45
		GameKeys.Direction.W:
			interactor_raycast.rotation_degrees = 90
		GameKeys.Direction.NW:
			interactor_raycast.rotation_degrees = 135
		GameKeys.Direction.N:
			interactor_raycast.rotation_degrees = 180
		GameKeys.Direction.NE:
			interactor_raycast.rotation_degrees = 225
		GameKeys.Direction.E:
			interactor_raycast.rotation_degrees = 270
		GameKeys.Direction.SE:
			interactor_raycast.rotation_degrees = 315
