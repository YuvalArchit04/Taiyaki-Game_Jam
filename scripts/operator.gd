extends Control

#@onreadys
@onready var cctv_viewport: SubViewport = $Workstation/MainMonitor/CCTVViewport
@onready var cctv_camera: Camera2D = $Workstation/MainMonitor/CCTVViewport/CCTVCamera
@onready var cctv_positions: Node2D = $"../../CCTVPositions"
@onready var camera_selector: VBoxContainer = $Workstation/CameraSelector
@onready var static_overlay: ColorRect = $Workstation/StaticOverlay
@onready var power_label: Label = $Workstation/PowerLabel
@onready var 


#Switch cams very important!
func switch_camera(marker: Marker2D):
	static_overlay.visible = true
	cctv_camera.global_position = marker.global_position
	cctv_camera.force_update_scroll()
	await get_tree().create_timer(0.2).timeout
	static_overlay.visible = false

func _ready():
	visible = NetworkManager.get_local_role() == NetworkManager.Role.OPERATOR

	if visible:
		cctv_viewport.world_2d = get_viewport().world_2d
		cctv_camera.make_current()
		cctv_camera.global_position = cctv_positions.get_node("Camera01").global_position
		cctv_camera.force_update_scroll()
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

	power_label.text = "Power: " + str(GameManager.power)
