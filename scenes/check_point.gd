extends Node3D
@export var player: Node3D 
func _ready() -> void:
	$MeshInstance3D.transparency = 0.5
	$MeshInstance3D2.transparency = 0.5
	
func _process(delta: float) -> void:
	var dist = sqrt((player.global_position.x-global_position.x) ** 2 + (player.global_position.y-global_position.y) ** 2 + (player.global_position.z-global_position.z) ** 2)
	print(dist)
	$MeshInstance3D.transparency = 1-dist/10
	$MeshInstance3D2.transparency = 1-dist/10
