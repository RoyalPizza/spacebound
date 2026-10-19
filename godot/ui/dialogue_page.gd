class_name DialoguePage
extends RefCounted
## One page of dialogue: its text, plus optional choices and who to tell about the pick.


## Text to type out.
var text: String = ""
## Choices shown after the text. Empty for a plain page.
var options: Array[String] = []
## Called with the chosen option. Unused for a plain page.
var on_chosen: Callable
