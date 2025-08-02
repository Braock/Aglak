extends CharacterBody2D

@export var base_speed := 200.0
@export var gravity := 1000.0
@export var jump_force := 400.0
@export var boost_decay := 50.0  # opsiyonel: boost zamanla azalsın istersen

var current_speed := 0.0
var speed_boost := 0.0
var speed_boost_timer := 0.0


func _ready():
	current_speed = base_speed
	add_to_group("player")

func boost_speed(amount: float, duration: float = 2.0):
	speed_boost += amount
	speed_boost_timer = duration
	print("BOOST UYGULANDI! amount = ", amount)


func _physics_process(delta):
	# Yerçekimi
	if not is_on_floor():
		velocity.y += gravity * delta

	# BOOST zamanlayıcısı (önce kontrol et)
	if speed_boost_timer > 0:
		speed_boost_timer -= delta
		if speed_boost_timer <= 0:
			speed_boost = 0.0

	# Hız hesaplama
	var total_speed = base_speed + speed_boost
	velocity.x = clamp(total_speed, 50.0, 1000.0)

	# DEBUG
	print("speed_boost:", speed_boost, " → velocity.x:", velocity.x)


	
	$AnimatedSprite2D.play("Run")
	print("Toplam hız (velocity.x): ", velocity.x)


	# Hareket ettir
	move_and_slide()
