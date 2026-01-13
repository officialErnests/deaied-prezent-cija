extends AnimationTree

var slide = 1
var sub_slide = 0
func _input(event: InputEvent) -> void:
	if Input.is_action_just_pressed("ui_left"):
		sub_slide = 0
		slide = max(slide - 1, 0)
		global.slideSet(sub_slide, slide)
		if global.slideGet() == 0:
			get_tree().reload_current_scene()
	if Input.is_action_just_pressed("ui_right"):
		sub_slide = 0
		slide = min(slide + 1, 13)
		global.slideSet(sub_slide, slide)
	if Input.is_action_just_pressed("ui_up"):
		sub_slide += 1
		global.slideSet(sub_slide, slide)
	if Input.is_action_just_pressed("ui_down"):
		sub_slide -= 1
		global.slideSet(sub_slide, slide)