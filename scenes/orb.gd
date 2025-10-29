extends Area3D
signal reset
var active = true
var time_wait = 3
var green: Color = Color(0.212, 0.91, 0.098, 1.0)
var gray: Color = Color(100,100,100)
var jump_status = true;

func _process(delta: float) -> void:
	if(!active):
		var mat: StandardMaterial3D = $MeshInstance3D.get_active_material(0)
		mat.albedo_color = gray
		emit_signal("reset")
		await get_tree().create_timer(3.0, false).timeout
		active = true
		mat.albedo_color = green

func _on_body_shape_entered(body_rid: RID, body: Node3D, body_shape_index: int, local_shape_index: int) -> void:
	if(body.is_in_group("player") && active == true):
		active = false
		
	pass # Replace with function body.


func _on_body_shape_exited(body_rid: RID, body: Node3D, body_shape_index: int, local_shape_index: int) -> void:
	pass # Replace with function body.


func _on_feet_jump_status(jump_status: bool) -> void:
	jump_status = jump_status
	pass # Replace with function body.
