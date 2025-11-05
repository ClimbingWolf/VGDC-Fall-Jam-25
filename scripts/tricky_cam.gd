extends Sprite3D
@export var camera_rot_node: Node3D
var main_camera:Camera3D
var mirror_cam: Camera3D

func _ready() -> void:
	main_camera = camera_rot_node.get_node("MainCamera")
	mirror_cam = get_node("SubViewport/Camera3D")
var rot = 180;
func _process(delta: float) -> void:
	mirror_cam.position
	position = -camera_rot_node.position
	rotation.x = -main_camera.rotation.x
	rotation.y = camera_rot_node.rotation.y + PI
	
	rotation_degrees.z = rot
	
	#rotation_degrees.z = rot
