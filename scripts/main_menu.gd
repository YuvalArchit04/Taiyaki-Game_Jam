extends Control

@onready var address_input: LineEdit = $CenterContainer/VBoxContainer/AddressInput
@onready var game_join: Button = $CenterContainer/VBoxContainer/JoinButton
@onready var game_host: Button = $CenterContainer/VBoxContainer/HostButton

func game_host_pressed():
	NetworkManager.host_game()

func game_join_pressed():
	NetworkManager.join_game(address_input.text)
	


func _ready():
	game_host.pressed.connect(game_host_pressed)
	game_join.pressed.connect(game_join_pressed)

