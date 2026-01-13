extends Label


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	global.slideUpdated.connect(slideTextUpdate);

func slideTextUpdate(p_anim_val, p_value) -> void:
	text = "Anim: " + str(p_anim_val) + "\nSlaids: " + str(p_value)
