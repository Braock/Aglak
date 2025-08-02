signal leg_broken

func _input_event(viewport, event, shape_idx):
	if event is InputEventMouseButton and event.pressed:
		emit_signal("leg_broken")
	    queue_free()
