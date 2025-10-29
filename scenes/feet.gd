extends Area3D

var force = 500
var can_jump = false
var parent: RigidBody3D;
signal jump_status(jump_status: bool);


func _ready() -> void:
	parent = get_parent() as RigidBody3D
	monitoring = true
	monitorable = true
	pass

	
func _process(delta: float) -> void:
	
	if(Input.is_action_pressed("jump") && can_jump):
		parent.linear_velocity.y = 0
		parent.apply_central_force(Vector3.UP * force)
		can_jump = false
		


func _on_body_shape_entered(body_rid: RID, body: Node3D, body_shape_index: int, local_shape_index: int) -> void:
	if(body.is_in_group("map")):
		can_jump = true
		emit_signal("jump_status", can_jump)


func _on_body_shape_exited(body_rid: RID, body: Node3D, body_shape_index: int, local_shape_index: int) -> void:
	if(body.is_in_group("map")):
		print(can_jump)
		can_jump = false
		emit_signal("jump_status", can_jump)
	


func _on_orb_reset() -> void:
	can_jump = true
	pass # Replace with function body.
