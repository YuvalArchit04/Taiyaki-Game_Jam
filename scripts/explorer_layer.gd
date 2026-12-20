extends CanvasLayer

func _ready():
	visible = NetworkManager.get_local_role() == NetworkManager.Role.EXPLORER