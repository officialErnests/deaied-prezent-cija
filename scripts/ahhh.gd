extends Node3D

@export var explosion : PackedScene

func _input(event: InputEvent) -> void:
	if Input.is_action_just_pressed("boom"):
		var temp = explosion.instantiate()
		add_child(temp)
		temp.emitting = true
		temp.get_node("Boom").play()
		await get_tree().create_timer(0.1).timeout
		for i in temp.get_node("Area3D").get_overlapping_bodies():
			if i is PhysicalBone3D:
				i.linear_velocity += Vector3(1,20,0)
		await get_tree().create_timer(1).timeout
		temp.queue_free()
