extends RigidBody2D

func _ready():
	PhysicsServer2D.body_set_mode(get_rid(), PhysicsServer2D.BODY_MODE_STATIC)
	contact_monitor = true
	max_contacts_reported = 1

func _input_event(viewport, event, shape_idx):
	if event is InputEventMouseButton and event.pressed:
		PhysicsServer2D.body_set_mode(get_rid(), PhysicsServer2D.BODY_MODE_RIGID)
		$AudioStreamPlayer2D.play()
