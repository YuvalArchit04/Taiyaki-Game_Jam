extends StaticBody2D

@export var power_cost: int = 10

@onready var animated_sprite: AnimatedSprite2D = $AnimatedSprite2D
@onready var collision_shape: CollisionShape2D = $CollisionShape2D

var is_open: bool = false

@rpc("any_peer", "call_local", "reliable")
func request_door():
	if not multiplayer.is_server():
		return
	if is_open:
		return
	var peer_id_temp = multiplayer.get_unique_id()
	if NetworkManager.get_peer_role(peer_id_temp) == NetworkManager.Role.OPERATOR:
		if GameManager.consume_power(power_cost):
			open_door.rpc()

@rpc("authority", "call_local", "reliable")
func open_door():
	if is_open:
		return
		
	is_open = true
	animated_sprite.play("open")
	await animated_sprite.animation_finished
	collision_shape.set_deferred("disabled", true)

