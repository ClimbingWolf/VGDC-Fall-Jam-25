extends Area3D
signal between_room_status(status: bool)

func _on_body_shape_entered(body_rid: RID, body: Node3D, body_shape_index: int, local_shape_index: int) -> void:
	if(body != null && body.is_in_group("player")):
		between_room_status.emit(true)


func _on_body_shape_exited(body_rid: RID, body: Node3D, body_shape_index: int, local_shape_index: int) -> void:
	if(body != null && body.is_in_group("player")):
		between_room_status.emit(false)
