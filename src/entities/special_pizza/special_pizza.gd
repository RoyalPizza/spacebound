class_name SpecialPizza
extends Entity

var talk_text: String = "The pizza agrees."
var check_text: String = "Looks tasty! I should take it."

func interact_talk() -> void:
    await UI.show_simple_dialogue(talk_text)

func interact_check() -> void:
    # freeze game
    var dialogue: DialogueControl = UI.create_dialogue()
    await dialogue.show_text("You smell the pizza, but it smells a bit fishy...")
    var eatResult = await dialogue.show_text_with_options("Do you want to eat it?", ["Yes", "No"])
    if eatResult == "Yes":
        # wait 1 sec
        # play vomit sound
        await dialogue.show_text("That was gross!")
        # subtract 1 health
    dialogue.finish_dialogue()
    # unfreeze game