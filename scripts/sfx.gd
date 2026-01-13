extends Node3D

func _input(event: InputEvent) -> void:
	if Input.is_action_just_pressed("boo"):
		$boo.play()
	if Input.is_action_just_pressed("clap"):
		$clap.play()
	if Input.is_action_just_pressed("troll"):
		$funni.play()