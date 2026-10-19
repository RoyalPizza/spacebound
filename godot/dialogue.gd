extends Object

var texts: Array[String]
var options: Array[String]

func add_text(text: String) -> void:
    texts.append(text)

func add_option(option: String) -> void:
    options.append(option)

class dialogue_option:
    var text: String