extends Control

#@onreadys
@onready var cctv_viewport: SubViewport = $MainMonitor/CCTVViewport
@onready var cctv_camera: Camera2D = $MainMonitor/CCTVViewport/CCTVCamera
@onready var cctv_positions: Node2D = $"../../CCTVPositions"
@onready var camera_selector: VBoxContainer = $CameraSelector

#Switch cams very important!
func switch_camera(marker: Marker2D):
	cctv_camera.global_position = marker.global_position
	cctv_camera.force_update_scroll()

func _ready():
	visible = NetworkManager.get_local_role() == NetworkManager.Role.OPERATOR

	if visible:
		cctv_viewport.world_2d = get_viewport().world_2d
		cctv_camera.make_current()
		switch_camera(cctv_positions.get_node("Camera01"))
		camera_selector.get_node("Camera01Button").pressed.connect(
			switch_camera.bind(cctv_positions.get_node("Camera01"))
		)
		camera_selector.get_node("Camera02Button").pressed.connect(
			switch_camera.bind(cctv_positions.get_node("Camera02"))
		)
		camera_selector.get_node("Camera03Button").pressed.connect(
			switch_camera.bind(cctv_positions.get_node("Camera03"))
		)
	else:
		cctv_viewport.render_target_update_mode = SubViewport.UPDATE_DISABLED
