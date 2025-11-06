extends RigidBody3D

@export var force = 800
var springing = false
var boing_timer = 1
var timer;

func _ready() -> void:
	timer = $Timer;
	contact_monitor = true
	max_contacts_reported = 10
	pass

func _process(delta: float) -> void:
	var test_i = false
	#print($Timer.time_left)
	for i in get_colliding_bodies():
		if i.is_in_group("player"):
			i = i as RigidBody3D
			if(!springing):

				#i.linear_velocity = Vector3.ZERO
				i.apply_central_force(force * global_transform.basis.y)
				springing = true
				timer.wait_time = boing_timer;
				timer.start();
				break

func _on_timer_timeout() -> void:
	springing = false;
