extends RigidBody3D

@export var force = 1000
var springing = false

func _ready() -> void:
	contact_monitor = true
	max_contacts_reported = 10
	pass
	
func _process(delta: float) -> void:
	var test_i = false
	for i in get_colliding_bodies():
		test_i = true
		if i.is_in_group("player"):
			i = i as RigidBody3D
			if(!springing):
				#i.linear_velocity = Vector3.ZERO
				i.apply_central_force(force * global_transform.basis.y)
			springing = true
			break
		springing = false
	if(!test_i):
		springing = false
