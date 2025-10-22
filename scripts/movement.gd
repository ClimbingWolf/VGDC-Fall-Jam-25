extends RigidBody3D
var mouse_sensitivity = 0.002
var vel = 5
var forward;
var left;

func _ready() -> void:
	Input.mouse_mode = Input.MOUSE_MODE_CAPTURED
func _input(event):
	if event is InputEventMouseMotion and Input.mouse_mode == Input.MOUSE_MODE_CAPTURED:
		$Node3D.rotate_y(-event.relative.x * mouse_sensitivity)
		$Node3D/MainCamera.rotate_x(-event.relative.y * mouse_sensitivity)
		$Node3D/MainCamera.rotation.x = clampf($Node3D/MainCamera.rotation.x, -deg_to_rad(70), deg_to_rad(70))

func _physics_process(delta: float) -> void:
	linear_velocity.x = 0
	linear_velocity.z = 0
	forward = -$Node3D/MainCamera.global_transform.basis.z	
	forward.y = 0
	left = -$Node3D/MainCamera.global_transform.basis.x	
	if(Input.is_action_pressed("forward")):
		linear_velocity += (forward * vel) 
	if(Input.is_action_pressed("down")):
		linear_velocity += (-forward * vel)
	if(Input.is_action_pressed("left")):
		linear_velocity += (left * vel)
	if(Input.is_action_pressed("right")):
		linear_velocity += (-left * vel)

func rot(vec: Vector3, deg) -> Vector3:
	return Vector3(vec.x * cos(deg_to_rad(deg) - vec.z*sin(deg_to_rad(deg))),0 , vec.x*sin(deg_to_rad(deg)) + vec.z * cos(deg_to_rad(deg)))
