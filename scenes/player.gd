extends CharacterBody2D

@onready var sprite: AnimatedSprite2D = $AnimatedSprite2D

const horizontal_speed = 300.0
const jump_velocity = -750.0


func _physics_process(delta: float) -> void:
	# vektorius gravitaciai dauginant is deltos, kad zaidejas nekristu kiekviena frame
	if not is_on_floor():
		velocity += get_gravity() * delta

	#jump logika
	#girl whatever
	if Input.is_action_just_pressed("jump") and is_on_floor():
		velocity.y = jump_velocity
	#horizontal mov
	#paima direction is inputs ir horizontalia velocity padaro i nustatyta speed
	var direction := Input.get_axis("move_left","move_right")
	
	if direction > 0:
		sprite.flip_h = false
	elif direction < 0:
		sprite.flip_h = true
	
	velocity.x = direction * horizontal_speed
	
	move_and_slide()
	
	#animations ihiheheheihihi
	#absf = abs btw
	var anim := "idle"
	if not is_on_floor():
		anim="jump"
	elif absf(velocity.x) > 0:
		anim="walk"
	
	if sprite.animation != anim or not sprite.is_playing():
		sprite.play(anim)
