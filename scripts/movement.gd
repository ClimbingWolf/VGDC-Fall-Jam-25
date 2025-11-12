extends RigidBody3D
var mouse_sensitivity = 0.002
var vel = 5
var forward;
var left;
var force = 20
var anti_force = -3;
var force_vec = Vector3(0,0,0);
signal no_jump;
@export var checkpoint: Node3D;
func _ready() -> void:
	Input.mouse_mode = Input.MOUSE_MODE_CAPTURED
func _input(event):
	if event is InputEventMouseMotion and Input.mouse_mode == Input.MOUSE_MODE_CAPTURED:
		$Node3D.rotate_y(-event.relative.x * mouse_sensitivity)
		$Node3D/MainCamera.rotate_x(-event.relative.y * mouse_sensitivity)
		$Node3D/MainCamera.rotation.x = clampf($Node3D/MainCamera.rotation.x, -deg_to_rad(70), deg_to_rad(70))

func _physics_process(delta: float) -> void:
	force_vec = Vector3(0,0,0);
	forward = -$Node3D/MainCamera.global_transform.basis.z	
	forward.y = 0
	left = -$Node3D/MainCamera.global_transform.basis.x	
	if(Input.is_action_pressed("forward")):
		force_vec += forward
	if(Input.is_action_pressed("down")):
		force_vec += -forward
	if(Input.is_action_pressed("left")):
		force_vec += left
	if(Input.is_action_pressed("right")):
		force_vec += -left
	if(force_vec != Vector3.ZERO):
		apply_central_force(force_vec * force/sqrt(force_vec.x**2 + force_vec.z**2))
	apply_central_force(anti_force * Vector3(linear_velocity.x, 0, linear_velocity.z) * (linear_velocity.x ** 2+ linear_velocity.z ** 2) ** 0.01)
	#print(linear_velocity.x ** 2+ linear_velocity.y ** 2+ linear_velocity.z ** 2)

func rot(vec: Vector3, deg) -> Vector3:
	return Vector3(vec.x * cos(deg_to_rad(deg) - vec.z*sin(deg_to_rad(deg))),0 , vec.x*sin(deg_to_rad(deg)) + vec.z * cos(deg_to_rad(deg)))


func _on_evil_kill() -> void:
	global_position = checkpoint.global_position
	linear_velocity = Vector3.ZERO
	global_rotation_degrees = checkpoint.global_rotation_degrees
	emit_signal("no_jump")
	pass # Replace with function body.
