class_name ItemKeysManager
extends Node

# Note: This script used to contain an enum for every item. But with the redesign we no longer need an enum. Now, this script will only ever hold the unique names. This is only for edge cases where we need to hardcode a name in the game. This at least makes it "referenceable" but its up to the developer. Its entirely possible this script stays empty.

const ITEM_PIZZA_NAME = "Pizza"