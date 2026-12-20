extends Node

#Signals
signal roles_updated

#Constants
const PORT: int = 7000
const MAX_CLIENTS: int = 1

#Variables
var peer = ENetMultiplayerPeer.new()
var host_role: Role = Role.NONE
var client_role: Role = Role.NONE
var client_id: int = 0

#Enums
enum Role {
    NONE,
    OPERATOR,
    EXPLORER
}

#rpcs and the funcs using it
@rpc("authority", "call_remote", "reliable")
func sync_roles(new_host_role: Role, new_client_role: Role):
	host_role = new_host_role
	client_role = new_client_role
	print("Host: ", host_role, " | Client: ", client_role)
	roles_updated.emit()

@rpc("authority", "call_local", "reliable")
func load_game():
	get_tree().change_scene_to_file("res://scenes/facility/facility.tscn")

#Func when your the host!
func host_game():
	var error = peer.create_server(PORT, MAX_CLIENTS)

	if error == OK:
		multiplayer.multiplayer_peer = peer
		print("Server started :D The Peer ID: ", multiplayer.get_unique_id())
		get_tree().change_scene_to_file("res://scenes/ui/lobby.tscn")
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

#Func for choosing what you wanna be!!
func select_role(selected_role: Role):
	if not multiplayer.is_server():
		return
	host_role = selected_role
	if host_role == Role.EXPLORER:
		client_role = Role.OPERATOR
	elif host_role == Role.OPERATOR:
		client_role = Role.EXPLORER
	print("Host: ", host_role, " | Client: ", client_role)
	if not multiplayer.get_peers().is_empty():
		sync_roles.rpc(host_role, client_role)
	roles_updated.emit()

#Func for starting game YASS
func start_game():
	if not multiplayer.is_server() or multiplayer.get_peers().is_empty() or host_role == Role.NONE or client_role == Role.NONE:
		return
	else:
		load_game.rpc()

#Func for chking what role you got yeaa
func get_local_role():
	if multiplayer.is_server():
		return host_role
	else:
		return client_role

#Func for checking player role
func get_peer_role(peer_id: int) -> Role:
	if peer_id == 1:
		return host_role
	elif peer_id == client_id:
		return client_role

	return Role.NONE

#Logs
func _on_peer_connected(id: int):
	print("Player connected! ID: ", id)
	if multiplayer.is_server():
		sync_roles.rpc_id(id, host_role, client_role)
		client_id = multiplayer.get_peers()[0]
func _on_peer_disconnected(id: int):
	print("Player disconnected :< ID: ", id)
func _connected_to_server():
	client_id = multiplayer.get_unique_id()
	print("Connected to Server " + str(client_id) + " Successfully!")
	get_tree().change_scene_to_file("res://scenes/ui/lobby.tscn")
func _failed_connection():
	print("Failed to Connect to Server...")

#When the script is ready(runs once)
func _ready():
	multiplayer.peer_connected.connect(_on_peer_connected)
	multiplayer.peer_disconnected.connect(_on_peer_disconnected)
	multiplayer.connected_to_server.connect(_connected_to_server)
	multiplayer.connection_failed.connect(_failed_connection)