class_name Ship
extends EntityEnum

func _on_interact_check() -> void:
    var dialogue_control: DialogueControl = UI.create_dialogue()
    dialogue_control.show_text(check_text)
