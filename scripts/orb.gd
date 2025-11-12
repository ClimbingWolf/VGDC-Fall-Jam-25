extends Area3D
signal reset
var active = true
var time_wait = 3
var green: Color = Color(0.212, 0.91, 0.098, 1.0)
var gray: Color = Color(0.381, 0.823, 0.97, 0.2)
var jump_status = true;
var evil_signal = true
var timer: Timer;
var mat: StandardMaterial3D

func _ready() -> void:
	mat = $MeshInstance3D.get_active_material(0)
	$CollisionShape3D.disabled = false
	
	timer = $Timer
	jump_status = true;
	active = true
	

func _process(delta: float) -> void:
	
	if(!active):
		
		
		mat.albedo_color = gray
		$MeshInstance3D.transparency = 0.4;
		if(evil_signal):
			$CollisionShape3D.disabled = true
			emit_signal("reset")
			evil_signal = false
			timer.wait_time = time_wait;
			timer.start()
	else:
		$MeshInstance3D.transparency = 0;
		
		


func _on_body_shape_entered(body_rid: RID, body: Node3D, body_shape_index: int, local_shape_index: int) -> void:
	if(body.is_in_group("player") && active == true):
		active = false
	pass # Replace with function body.


func _on_body_shape_exited(body_rid: RID, body: Node3D, body_shape_index: int, local_shape_index: int) -> void:
	pass # Replace with function body.


func _on_feet_jump_status(jump_status: bool) -> void:
	jump_status = jump_status
	pass # Replace with function body.


func _on_timer_timeout() -> void:
	evil_signal = true
	active = true
	mat.albedo_color = green
	$CollisionShape3D.disabled = false
