class_name SpecialPizza
extends Pizza

@export var some_other_text: Array[String] = [
    "You smell the pizza but it smells a bit fishy...", 
    "Do you want to eat it?"
]

func _on_interact_check() -> void:
    # freeze game (stop auto movement and allow ui input only)
    # start cutscene
    # show text: You smell the pizza, but it smells a bit fish...
    # wait for input
    # clear text
    # show text: Do you want to eat it?
    # show options: yes | no
    # wait for input
    # play eat sound, hide pizza
    # wait 1 sec
    # play vomit sound
    # show text: That was gross!
    # subtract 1 health
    # end cutscene
    # unfreeze game
    
    var dialogue: DialogueControl = UI.create_dialogue()
    dialogue.show_text("You smell the pizza, but it smells a bit fish...")
    dialogue.show_text("Do you want to eat it?")

    UI.show_simple_dialogue(check_text)
    Inventory.modify_items(GameKeys.Item.SpecialPizza, 1)
    Quest.collected_specialpizza()