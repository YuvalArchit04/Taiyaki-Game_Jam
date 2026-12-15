extends Node

#Constants
const PORT: int = 7000
const MAX_CLIENTS: int = 1

#Variables
var peer = ENetMultiplayerPeer.new()

#Func when your the host!
func host_game():
	var error = peer.create_server(PORT, MAX_CLIENTS)

	if error == OK:
		multiplayer.multiplayer_peer = peer
		print("Server started :D The Peer ID: ", multiplayer.get_unique_id())
	else:
		print(error)

#Func when your joining a host's game!
func join_game(address: String):
	var error = peer.create_client(address, PORT)

	if error == OK:
		multiplayer.multiplayer_peer = peer
		print("Connecting to server...")
	else:
		print(error)

#Logs
func _on_peer_connected(id: int):
	print("Player connected! ID: ", id)

func _on_peer_disconnected(id: int):
	print("Player disconnected :< ID: ", id)

func _connected_to_server():
	print("Connected to Server " + str(multiplayer.get_unique_id()) + " Successfully!")

func _failed_connection():
	print("Failed to Connect to Server...")

func _ready():
	multiplayer.peer_connected.connect(_on_peer_connected)
	multiplayer.peer_disconnected.connect(_on_peer_disconnected)
	multiplayer.connected_to_server.connect(_connected_to_server)
	multiplayer.connection_failed.connect(_failed_connection)