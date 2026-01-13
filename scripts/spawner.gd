extends Node3D

@export var terry: PackedScene
@export var file: String
@export var velocity_add: Vector3
# Called when the node enters the scene tree for the first time.

func spawnTerry() -> void:
	var temp_terry = terry.instantiate()
	add_child(temp_terry)
	# PhysicalBone3D.new().linear_velocity
	temp_terry.get_node("Skeleton3D/PhysicalBoneSimulator3D/Physical Bone Body").linear_velocity += velocity_add
	
	if temp_terry.has_method("genBrain"):
		if file:
			var file_loaded_ai = FileAccess.open(file, FileAccess.READ)
			var json_loaded_ai = JSON.parse_string(file_loaded_ai.get_line())

			temp_terry.loadBrain(json_loaded_ai[1])
		else:
			temp_terry.genBrain()

func deleteTerry() -> void:
	for i in get_children():
		i.queue_free()