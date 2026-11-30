extends Parallax2D

@export var strength := 20


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	var centre = get_viewport_rect().size 
	var mouse = get_viewport().get_mouse_position()
	var offset = (mouse-centre) /centre
	scroll_offset = -offset  * strength
