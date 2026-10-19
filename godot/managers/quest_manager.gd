extends Node
## Autoload. Tracks quest progress and plays a sound when a quest is completed.


## Emitted once when [param quest] is completed.
signal quest_completed(quest: QuestInfo)

const PIZZA_COLLECTOR: QuestInfo = preload("res://quests/pizza_collector.tres")
const COMPLETED_SOUND: AudioStream = preload("res://audio/tune.ogg")
const SPECIAL_PIZZAS_NEEDED: int = 3

var _completed: Dictionary[QuestInfo, bool] = {}
var _special_pizzas_collected: int = 0
var _sfx_player: AudioStreamPlayer


func _ready() -> void:
	_sfx_player = AudioStreamPlayer.new()
	_sfx_player.stream = COMPLETED_SOUND
	add_child(_sfx_player)


## Returns true if [param quest] has been completed.
func is_completed(quest: QuestInfo) -> bool:
	return _completed.get(quest, false)


## Counts a collected special pizza. Completes Special Pizza Collector on the last one.
func collect_special_pizza() -> void:
	_special_pizzas_collected += 1
	if _special_pizzas_collected == SPECIAL_PIZZAS_NEEDED:
		_complete(PIZZA_COLLECTOR)


func _complete(quest: QuestInfo) -> void:
	if is_completed(quest):
		return

	_completed[quest] = true
	_sfx_player.play()
	quest_completed.emit(quest)
