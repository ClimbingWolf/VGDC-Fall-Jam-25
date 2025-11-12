extends MeshInstance3D
@export var rotation_deg: int
@onready var dummy_cam_rotator = $DummyCamRotator
@onready var dummy_cam = $DummyCamRotator/DummyCam
@onready var mirror_cam = $SubViewport/Camera3D
@onready var current_room_collision = $CurrentRoomChecker
@onready var both_room_collision = $HaveBothRooms
@onready var next_room_collision = $NextRoomChecker
var physics_objects: Node3D
var map_anchor: Node3D;
var map_node: Node3D;
var current_room: bool = false;
var between_room: bool = false;
var next_room: bool = false;
var dupe_mirrors: Node3D;
var dupe_map: Node3D;
var dupe_anchor: Node3D;
@export var cam_rot_deg: int;
@export var rotator_offset: int = 0;
@export var check_point: Node3D;
@export var player: Node3D;


func _ready():
	
	if(cam_rot_deg == null):
		cam_rot_deg = rotation_deg
	set_surface_override_material(0, get_surface_override_material(0).duplicate())
	get_surface_override_material(0).set_shader_parameter("refl_tx", $SubViewport.get_texture())
	scale.y = 1
	scale.z = 1
	scale.x = 1
	map_node = get_parent().get_parent()
	map_anchor = map_node.get_parent()
	#
	#scale.z = -1
	add_to_group("mirrors")
	$SubViewport.size = Vector2(1920,1080)
 
func update_cam(main_cam_transform):
	dummy_cam_rotator.rotation = Vector3.ZERO
	scale.z *= -1
	scale.y *= -1
	
	dummy_cam.global_transform = main_cam_transform
	#dummy_cam.rotation = dummy_cam_rotator.rotation
	scale.y *= -1
	scale.z *= -1
	dummy_cam_rotator.rotate_y(deg_to_rad(rotation_deg))
	#dummy_cam.rotate_object_global()
	
	mirror_cam.global_transform = dummy_cam.global_transform;
	mirror_cam.global_transform.basis.x *= -1

func _process(delta: float) -> void:
	#print(between_room)
	#print(current_room, between_room, next_room)
	if(between_room && dupe_anchor == null):
		#print("duped")
		dupe_anchor = map_anchor.duplicate()
		dupe_map = dupe_anchor.get_node("Map")
		map_anchor.add_sibling(dupe_anchor)
		dupe_mirrors = dupe_map.get_node("Magic Walls")
		
		#for i in dupe_mirrors.get_children():
			#i.rotation_deg *=-1
		for i in dupe_map.get_children():
			i.top_level = true
		dupe_anchor.global_transform = global_transform
		dupe_map.global_position = dupe_anchor.global_position
		dupe_map.rotation = Vector3.ZERO
		#dupe_map.global_position = map_anchor.global_position
		for i in dupe_map.get_children():
			i.top_level = false
			
		#dupe_anchor.rotation_degrees.y += 180
		dupe_map.rotation_degrees.y += rotation_deg
		dupe_map.rotation_degrees.x += 180
		dupe_mirrors.process_mode = Node.PROCESS_MODE_DISABLED
		dupe_mirrors.visible = false 
		
		#dupe_map.rotation_degrees.x += rotation_deg
		#dupe_map.rotate_x(deg_to_rad(rotation_deg))
	if(current_room && dupe_anchor != null && !between_room):
		print("removing next room")
		dupe_anchor.queue_free()
		set_surface_override_material(0, get_surface_override_material(0).duplicate())
		get_surface_override_material(0).set_shader_parameter("refl_tx", $SubViewport.get_texture())
		
	if(next_room && dupe_anchor != null && !between_room):
		print("removing last room")
		check_point.global_position = player.global_position
		check_point.global_rotation = player.global_rotation
		
		dupe_mirrors.process_mode = Node.PROCESS_MODE_INHERIT
		dupe_mirrors.visible = true 
		map_anchor.queue_free()
		
		
		
		
		


func _on_current_room_checker_current_room_status(status: bool) -> void:
	current_room = status


func _on_next_room_checker_next_room_status(status: bool) -> void:
	next_room = status


func _on_have_both_rooms_between_room_status(status: bool) -> void:
	between_room = status
