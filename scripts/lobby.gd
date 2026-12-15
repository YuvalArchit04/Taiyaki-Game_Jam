extends Node

#Assigning Nodes to Variables
@onready var operator_button: Button = $CenterContainer/VBoxContainer/OperatorButton
@onready var explorer_button: Button = $CenterContainer/VBoxContainer/ExplorerButton

func _on_operator_clicked():
	NetworkManager.select_role(NetworkManager.Role.OPERATOR)

func _on_explorer_clicked():
	NetworkManager.select_role(NetworkManager.Role.EXPLORER)

func _ready():
	operator_button.pressed.connect(_on_operator_clicked)
	explorer_button.pressed.connect(_on_explorer_clicked)
