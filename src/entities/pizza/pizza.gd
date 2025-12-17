class_name Pizza
extends Entity

var talk_text: String = "Do you normally talk to your food?"
var check_text: String = "Looks tasty! I should take it."

func _on_interact_talk() -> void:
    await UI.show_simple_dialogue(talk_text)

func _on_interact_check() -> void:
    await UI.show_simple_dialogue(check_text)
    Inventory.modify_items(GameKeys.EntityEnum.Pizza, 1)
    queue_free()

func _on_use_tool(item: GameKeys.EntityEnum, dialogue_control: DialogueControl) -> void:
    # if this is not a tool, return now
    if item < GameKeys.MIN_TOOL_ID:
        return

    match item:
        GameKeys.EntityEnum.Soap:
            await dialogue_control.add_text("\nNo one likes dirty " + GameKeys.get_item_name(GameKeys.EntityEnum.Pizza) + ".")
        GameKeys.EntityEnum.HairClippers:
            await dialogue_control.show_text("\nThere are no toppings on the " + GameKeys.get_item_name(GameKeys.EntityEnum.Pizza) + " now.")
        GameKeys.EntityEnum.Toaster:
            await dialogue_control.show_text("\nNow the " + GameKeys.get_item_name(GameKeys.EntityEnum.Pizza) + " is extra crunchy!")
        _:
            await dialogue_control.show_text("\nDEFAULT TEXT FOR " + GameKeys.get_item_name(GameKeys.EntityEnum.Pizza))
    
    # TODO: not a fan of this... But the interactor can't await the interactee right now
    dialogue_control.finish_dialogue()