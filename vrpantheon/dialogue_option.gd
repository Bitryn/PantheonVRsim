extends Area3D

@export var Num := 0 
#number used to determine which options are to show up



# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	pass

func Display(t):
	$L.text = t
	pass
