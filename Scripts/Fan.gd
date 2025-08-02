extends Area2D

@export var boost_amount := 300.0
@export var duration := 2.0

var activated := false

func _ready():
	input_pickable = true

func _input_event(viewport, event, shape_idx):
	if event is InputEventMouseButton and event.pressed and not activated:
		activated = true
		modulate = Color(0.7, 0.7, 1.0)  # Görsel efekt, isteğe bağlı

		print("FAN TIKLANDI ✅")  # Burası terminale yazacak

		var player = get_tree().get_first_node_in_group("player")
		if player:
			var fan_position = global_position.x
			var player_position = player.global_position.x

			if fan_position < player_position:
				# Fan arkadaysa (solda): hızlandır
				player.boost_speed(boost_amount, duration)
			else:
				# Fan öndeyse (sağda): yavaşlat
				player.boost_speed(-boost_amount, duration)
