extends Node3D

var CurrDialNode = "00"
@export var CurrDialTree := "NoFault"
#List of Trees ^^^ : JoeyOrb, 

var Initiated = false # is this dialogue window out currently?

#var RecordedY = 0

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	Globsig.PlayerChose.connect(ChosenOpt)
	#visible = false
	#RecordedY = position.y
	#position.y = -4*int(visible) #you're hiding dialogue box under the floorboards?
	position.y += -3
	get_parent().Attached = true
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	pass

func Initiate(): #When player jumps on SP with dialogue
	#Check the flags here
	if InitFlagCheck() :
		return
	if  Initiated:
		return
	
	###########  after the init flags  #########
	#$DialogueMain.position.y += 2
	position.y += 3
	ScreenBuilder( CurrDialTree, CurrDialNode)
	print("Dialog ", CurrDialTree, " initiated")
	Initiated = true
	

func Retract(): #When player jumps off SP with dialogue
	#Check the flags here
	if InitFlagCheck() :
		return
	if  !Initiated:
		return
	
	position.y += -3
	print("Dialog ", CurrDialTree, " retracted")
	Initiated = false

func InitFlagCheck():
	if CurrDialTree =="JoeyOrb" && Globvar.Flags[0] :
		return true
	
	
	pass


###########################
func ScreenBuilder( DialTree, ScreenNode): #fills everything with text and such
	var MapNode
	var ScreenID = 0 #  ID of a dNode that the screen is built around
	#var ScreenIDplus = 1
	var ScreenTreeSize
	if DialTree == "JoeyOrb":
		MapNode = Dialogue.JoeyOrbMap
	ScreenID = MapNode.find(ScreenNode)
	#ScreenIDplus += ScreenID
	ScreenTreeSize = MapNode[ScreenID+1].size()
	
	$DialogueOption1.visible = false
	$DialogueOption2.visible = false
	$DialogueOption3.visible = false
	$DialogueOption4.visible = false
	
	var n
	n = MapNode[ScreenID+1][0]
	$Big.text = Dialogue.PullText(DialTree, n)
	
	if ScreenTreeSize > 1 : 
		n = MapNode[ScreenID+1][1] #last [] starts from 0
		$DialogueOption1.Display( Dialogue.PullText(DialTree, n) )
		$DialogueOption1.visible = true
	
	if ScreenTreeSize > 2 : 
		n = MapNode[ScreenID+1][2] #last [] starts from 0
		$DialogueOption2.Display( Dialogue.PullText(DialTree, n) )
		$DialogueOption2.visible = true
	
	if ScreenTreeSize > 3 : 
		n = MapNode[ScreenID+1][3] #last [] starts from 0
		$DialogueOption3.Display( Dialogue.PullText(DialTree, n) )
		$DialogueOption3.visible = true
	
	if ScreenTreeSize > 4 : 
		n = MapNode[ScreenID+1][4] #last [] starts from 0
		$DialogueOption4.Display( Dialogue.PullText(DialTree, n) )
		$DialogueOption4.visible = true
	
	
	
	
	pass

func ChosenOpt(num): #num 1-4
	print("From ChosenOpt func: ",num)
	match  num:
		1:
			pass
		2:
			pass
		3:
			pass
		4:
			pass
	
	pass
