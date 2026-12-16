extends Node

#Assigning Nodes to Variables
@onready var operator_button: Button = $CenterContainer/VBoxContainer/OperatorButton
@onready var explorer_button: Button = $CenterContainer/VBoxContainer/ExplorerButton
@onready var start_button: Button = $CenterContainer/VBoxContainer/StartButton
@onready var status_text: Label = $CenterContainer/VBoxContainer/StatusLabel

func _on_roles_updated():
	print("Role update signal received!")
	var role = NetworkManager.Role.NONE
	if multiplayer.is_server():
		role = NetworkManager.host_role
	else:
		role = NetworkManager.client_role

	if role == NetworkManager.Role.NONE:
		status_text.text = "Waiting for Role Selection!"
	else:
		status_text.text = "You are the " + NetworkManager.Role.keys()[role]
func _on_operator_clicked():
	NetworkManager.select_role(NetworkManager.Role.OPERATOR)

func _on_explorer_clicked():
	NetworkManager.select_role(NetworkManager.Role.EXPLORER)

func _update_start_button():
	start_button.disabled = (
		not multiplayer.is_server()
		or multiplayer.get_peers().is_empty()
		or NetworkManager.host_role == NetworkManager.Role.NONE
		or NetworkManager.client_role == NetworkManager.Role.NONE
	)

#func _on_connection_changed(_id):
#	_update_start_button()

func _ready():
	operator_button.pressed.connect(_on_operator_clicked)
	explorer_button.pressed.connect(_on_explorer_clicked)
	start_button.pressed.connect(NetworkManager.start_game)

	NetworkManager.roles_updated.connect(_on_roles_updated)
#	multiplayer.peer_connected.connect(_on_connection_changed)
#	multiplayer.peer_disconnected.connect(_on_connection_changed)

	if multiplayer.is_server() == false:
		operator_button.disabled = true
		explorer_button.disabled = true
		start_button.disabled = true
		operator_button.tooltip_text = "Only the host can select characters."
		explorer_button.tooltip_text = "Only the host can select characters."

	_on_roles_updated()
	start_button.disabled = not multiplayer.is_server()