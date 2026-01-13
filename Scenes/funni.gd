extends Node3D

func _input(event: InputEvent) -> void:
	if Input.is_action_just_pressed("spawn"):
		for i in get_children():
			i.spawnTerry()
	if Input.is_action_just_pressed("delete"):
		for i in get_children():
			i.deleteTerry()