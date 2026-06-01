extends Node


@export var JoeyOrbMap :=[ #node and texts/nodes related to it
"00",[
	"0", "a", "b", "c"
	],

"a",[
	"0a", "aa", "ab", "ac"
	],


"ac",[
	"0ac", "aca",
	],

"b",[
	"0b", "ba"
	],

"ba",[
	"0ba", "baa", 
	],

"baa",[
	"0baa", "baaa", 
	],

"c",[
	"0c", "ca",
	],

"ca",[
	"0ca", "caa", "cab"
	],

"caa",[
	"0caa", "caaa",
	],



"0w0",[
	"0", "a", "b", "c"
	],

]












# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	#print("sample: ", $JoeyOrb.get_node("0ac").text )
	print(PullText("JoeyOrb","caa"))
	print("dNode Finder finds:  ", JoeyOrbMap.find("00"))
	
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	pass

func PullText(dialHolder:String,dialID:String): 
	#^^ dialogue holding node(like JoeyOrb) and 
	#name(id) of text node (like 0ba)
	
	return get_node(dialHolder).get_node(dialID).text
