extends Area3D

var force = 500
var can_jump = false
var parent: RigidBody3D;
var net_enters = 0;
var last_enters = 0;
signal jump_status(jump_status: bool);
 

func _ready() -> void:
	parent = get_parent() as RigidBody3D
	monitoring = true
	monitorable = true
	pass

	
func _process(delta: float) -> void:
	if(net_enters > 0):
		can_jump = true
	elif(net_enters != last_enters && net_enters ==0 ):
		can_jump = false
	if(Input.is_action_pressed("jump") && can_jump):
		parent.linear_velocity.y = 0
		parent.apply_central_force(Vector3.UP * force)
		can_jump = false
	last_enters = net_enters
	


func _on_body_shape_entered(body_rid: RID, body: Node3D, body_shape_index: int, local_shape_index: int) -> void:
	if(body.is_in_group("map")):
		net_enters +=1
	if(body.is_in_group("lava")):
		print("EVIL LAVA")


func _on_body_shape_exited(body_rid: RID, body: Node3D, body_shape_index: int, local_shape_index: int) -> void:
	if(body!= null && body.is_in_group("map")):
		net_enters -= 1
	


func _on_orb_reset() -> void:
	print("new jump")
	can_jump = true
	pass # Replace with function body.


func _on_player_no_jump() -> void:
	can_jump = false
	pass # Replace with function body.
