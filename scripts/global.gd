extends Node

var slide_anim = 0
var slide = 0;
signal slideUpdated(slide_anim, p_value)

func slideSet(p_slide_anim, p_value) -> void:
	slide_anim = p_slide_anim
	slide = p_value
	slideUpdated.emit(slide_anim, slide)

func slideGet() -> int:
	return slide