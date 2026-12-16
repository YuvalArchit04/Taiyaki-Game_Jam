extends CharacterBody2D

var speed = 200.0


func _ready():
	
	if NetworkManager.host_role == NetworkManager.Role.EXPLORER:
		set_multiplayer_authority(1)
	else:
		set_multiplayer_authority(NetworkManager.client_id)
	
	$Camera2D.enabled = is_multiplayer_authority()

func _physics_process(_delta):

	#Ensures only Explorer can move :O
	if not is_multiplayer_authority():
		return

	var direction = Input.get_vector("move_left", "move_right", "move_up", "move_down")
	velocity = direction * speed

	move_and_slide()
	if direction != Vector2.ZERO:
		print("Direction: ", direction, " | Position: ", global_position)