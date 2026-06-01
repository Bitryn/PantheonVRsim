extends XROrigin3D

var LHandTouch = false #are hands touching something?
var RHandTouch = false

var LHandJump = false #are hands pointing to a stand point?
var RHandJump = false

var SPpos = Vector3(0,0,0)
var AimedSP # Stand point that is pointed towards
#var TakenSP # Stand point that player stands on
var AimedOpt # Dialogue Option that is pointed towards

var HandVertAngle = 0

var MatActive = preload("res://shader/active.tres") #debug and response materials
var MatInactive = preload("res://shader/inactive.tres")

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	Globvar.PlayerNode = self.get_path()
	
	
	#$Rhand/Rjumper/pointer.set_surface_override_material()
	#$Rhand/Rjumper/pointer.set_material_override("res://shader/active.tres")
	# CORRECT ->   $Rhand/Rjumper/pointer.material_override = MatActive
	#material_override
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	$debug.text = "LJ: " + str(LHandJump) + "\nRJ: " + str(AimedSP) + "\nStandPos: " + str(SPpos)
	
	if Input.is_action_just_pressed("Jump"):
		PointerAct()
	elif Input.is_action_just_released("Jump"):
		PointerDeact()
	
	if Input.is_action_just_pressed("Jump") &&( LHandJump || RHandJump ):
		Jump()
	
	if Input.is_action_just_pressed("Choose") && ( LHandTouch || RHandTouch):
		ChooseOpt()
	
	rotate_y(     deg_to_rad(  float(Input.is_action_pressed("ui_left")) - float(Input.is_action_pressed("ui_right")  )     ) )
	
	HandVertAngle = 0.8* deg_to_rad( float(Input.is_action_pressed("ui_up")) - float(Input.is_action_pressed("ui_down")  ))
	$Lhand.rotation.x += HandVertAngle
	$Rhand.rotation.x += HandVertAngle
	

############# INTERACTIONS ###############

func Jump():
	global_position = SPpos 
	Globsig.PlayerJumped.emit(AimedSP.name )
	print(AimedSP.name)
	

func TouchOption(area, em):
	if area.is_in_group("Option"):
		print(area.name, " : ", em)
		area.get_node("particles").emitting = em
		AimedOpt = area

func ChooseOpt():
	
	Globsig.PlayerChose.emit(AimedOpt.Num)
	
	pass

############################### AREAS #########################
######################TOUCHERS###############



func _on_ltoucher_area_entered(area: Area3D) -> void:
	if area.is_in_group("Touch"):
		LHandTouch = true
		AimedOpt = area
		$Lhand/Ltoucher/Mesh.material_override = MatActive
		TouchOption(area,true)


func _on_ltoucher_area_exited(area: Area3D) -> void:
	if area.is_in_group("Touch"):
		LHandTouch = false
		
		$Lhand/Ltoucher/Mesh.material_override = MatInactive
		TouchOption(area,false)

func _on_rtoucher_area_entered(area: Area3D) -> void:
	if area.is_in_group("Touch"):
		RHandTouch = true
		AimedOpt = area
		$Rhand/Rtoucher/Mesh.material_override = MatActive
		TouchOption(area,true)


func _on_rtoucher_area_exited(area: Area3D) -> void:
	if area.is_in_group("Touch"):
		RHandTouch = false
		
		$Rhand/Rtoucher/Mesh.material_override = MatInactive
		TouchOption(area,false)


#############Jumpers#########
func _on_ljumper_area_entered(area: Area3D) -> void:
	if area.is_in_group("SP"):
		LHandJump = true
		SPpos = area.global_position
		AimedSP = area
		
		$Lhand/Ljumper/pointer.material_override = MatActive


func _on_ljumper_area_exited(area: Area3D) -> void:
	if area.is_in_group("SP"):
		LHandJump = false
		
		$Lhand/Ljumper/pointer.material_override = MatInactive


func _on_rjumper_area_entered(area: Area3D) -> void:
	if area.is_in_group("SP"):
		RHandJump = true
		SPpos = area.global_position
		AimedSP = area
		
		$Rhand/Rjumper/pointer.material_override = MatActive


func _on_rjumper_area_exited(area: Area3D) -> void:
	if area.is_in_group("SP"):
		RHandJump = false
		
		$Rhand/Rjumper/pointer.material_override = MatInactive


######################### XR CONTROL ########################

### IF THESE BREAK CHANGE Bname to name AND IGNORE WARNING S

func _on_lhand_button_pressed(Bname: String) -> void:
	
	if Bname == "trigger_click" ||Bname == "ax_button" : 
		PointerAct()
		if LHandJump || RHandJump:
			Jump()


func _on_lhand_button_released(Bname: String) -> void:
	if Bname == "trigger_click" ||Bname == "ax_button": PointerDeact()


func _on_rhand_button_pressed(Bname: String) -> void:
	if Bname == "trigger_click" ||Bname == "ax_button": 
		PointerAct()
		if LHandJump || RHandJump:
			Jump()
	


func _on_rhand_button_released(Bname: String) -> void:
	if Bname == "trigger_click" ||Bname == "ax_button": PointerDeact()

func PointerAct():
	$Lhand/Ljumper/pointer.material_override = MatActive
	$Rhand/Rjumper/pointer.material_override = MatActive

func PointerDeact():
	$Lhand/Ljumper/pointer.material_override = MatInactive
	$Rhand/Rjumper/pointer.material_override = MatInactive
