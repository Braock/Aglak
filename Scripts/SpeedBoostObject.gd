extends Area2D

@export var boost_amount := 100.0
@export var boost_duration := 2.0

func _input_event(viewport, event, shape_idx):
	if event is InputEventMouseButton and event.pressed:
		var player = get_node("/root/MainScene/Player")  # Sahne yoluna göre ayarla
		if player.has_method("boost_speed"):
			player.boost_speed(boost_amount, boost_duration)
			queue_free()  # Tek kullanımlıksa
