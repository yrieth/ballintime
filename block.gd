extends StaticBody3D

class_name Block
const DEFAULT_POSITIONS: Array[Vector3] = [Vector3(0,-1,2),Vector3(0,-1,0),Vector3(0,-1,-2)]

var mesh_inst: MeshInstance3D
var collision_shape: CollisionShape3D

signal block_freed

func _ready() -> void:
	visible=false
	mesh_inst = MeshInstance3D.new()
	mesh_inst.mesh = BoxMesh.new()
	mesh_inst.mesh.size = Vector3(6, 1, 2)
	add_child(mesh_inst)
	collision_shape = CollisionShape3D.new()
	collision_shape.shape = BoxShape3D.new()
	collision_shape.shape.size = Vector3(6,1,2)
	add_child(collision_shape)

func put_block(line: int, x: float, speed: float = 1) -> void:
	position = DEFAULT_POSITIONS[line] + Vector3(x,0,0)
	visible = true
	var tween: Tween = create_tween()
	tween.tween_property(self, "position", self.position+Vector3(0,1,0), 1.0/speed)
	
func unput_block(speed: float = 1) -> void:
	var tween: Tween = create_tween()
	tween.tween_property(self, "position", self.position+Vector3(0,-1,0), 1.0/speed)
	tween.tween_property(self, "visible", false, 0)
	tween.tween_callback(block_freed.emit)
	
