class_name Pizza
extends BaseItem

var talk_text: String = "The pizza agrees"
var check_text: String = "Looks tasty! I should take it."

func _ready() -> void:
    interactable.on_interact_talk.connect(_on_interact_talk)
    interactable.on_interact_check.connect(_on_interact_check)
    interactable.on_interact_fight.connect(_on_interact_fight)
    interactable.on_interact_use_item.connect(_on_use_item)
    interactable.on_interact_equip_item.connect(_on_equip_item)
    interactable.on_interact_give_item.connect(_on_give_item)
    interactable.on_interact_drop_item.connect(_on_drop_item)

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
    Inventory.modify_items(GameKeys.Item.Pizza, 1)