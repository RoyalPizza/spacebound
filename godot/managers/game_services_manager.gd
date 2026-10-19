class_name GameServicesManager
extends Node

var _services: Dictionary[GameKeys.Service, Object] = {}

# TODO: add safety to check if the service has already been registered
func register(service: GameKeys.Service, instance: Object) -> void:
    _services[service] = instance

func unregister(service: GameKeys.Service) -> void:
    _services.erase(service)

func get_service(service: GameKeys.Service) -> Variant:
    return _services.get(service)
