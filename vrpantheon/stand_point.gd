extends Area3D

@export var Taken := false
@export var Attached := false

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	Globsig.PlayerJumped.connect(PlayerJ)
	#if Attached:
		#$DialogueMan.position.y += -4
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	$Label3D.text = str(Taken)
	#if Attached:
		#if $DialogueMain.visible != Taken: $DialogueMain.visible = Taken
	#pass

func PlayerJ(SPname):
	#print("SP detected some Jump")
	if SPname == self.name:
		Taken = true
		if Attached: 
			$DialogueMain.Initiate()
	else: 
		Taken = false 
		#print(self.name, "  Atta:",Attached)
		if Attached: 
			$DialogueMain.Retract()
	
	
	#print(Taken)
	
