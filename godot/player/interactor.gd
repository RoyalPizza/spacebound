class_name Interactor
extends Node2D
## Finds the entity in front of the player with a raycast that turns with the player.


const DEGREES_PER_DIRECTION: float = 45.0

var _facing_entity: Entity

@onready var _raycast: RayCast2D = $RayCast2D


func _physics_process(_delta: float) -> void:
	_facing_entity = null
	if not _raycast.is_colliding():
		return

	# The raycast hits an entity's InteractableArea2D. Its owner is the entity scene root.
	var collider: Object = _raycast.get_collider()
	if collider is Node and collider.owner is Entity:
		_facing_entity = collider.owner


## Returns the entity in front of the player, or null if there is none.
func get_facing_entity() -> Entity:
	if is_instance_valid(_facing_entity) and not _facing_entity.is_queued_for_deletion():
		return _facing_entity
	return null


## Points the raycast in [param direction]. The raycast points south at 0 degrees.
func update_direction(direction: Direction.Value) -> void:
	var steps_from_south: int = direction - Direction.Value.S
	_raycast.rotation_degrees = fposmod(steps_from_south * DEGREES_PER_DIRECTION, 360.0)
