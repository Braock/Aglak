extends Node2D

@onready var area := $Area2D
@onready var anim := $AnimationPlayer

var is_falling := false

func _ready():
	area.input_pickable = true
	area.connect("input_event", Callable(self, "_on_area_input"))

func _on_area_input(_viewport, event, _shape_idx):
	if event is InputEventMouseButton and event.pressed and not is_falling:
		print("✅ MASA SAĞ AYAĞINDAN TIKLANDI")
		is_falling = true

		if anim.has_animation("Break"):
			anim.play("Break")
		else:
			print("❌ 'Break' animasyonu bulunamadı")
