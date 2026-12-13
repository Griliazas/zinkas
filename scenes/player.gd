extends CharacterBody2D

@onready var sprite: AnimatedSprite2D = $AnimatedSprite2D

const horizontal_speed = 300.0
const jump_velocity = -750.0
const jump_mult = 0.5
const wall_speed = 130.0
const wall_push = 320.0
const gravity_mult = 1.8	

var last_wall: float = 0.0

func _physics_process(delta: float) -> void:
	
	# vektorius gravitaciai dauginant is deltos, kad zaidejas nekristu kiekviena frame
	if not is_on_floor():
		var gravity := get_gravity();
		if velocity.y > 0:
			gravity*=gravity_mult
		velocity += gravity * delta
	else:
		last_wall = 0.0
		
	if is_on_wall() and not is_on_floor() and velocity.y > wall_speed:
		if Input.is_action_pressed("move_left") or Input.is_action_pressed("move_right"):
			velocity.y = wall_speed

	#jump logika
	#girl whatever
	#wall jump get wall normal reikalingas del axis kad launchintu i teisinga puse ok
	#last wall kad patikrintu ant kurios wall paskutini kart buvo
	if Input.is_action_just_pressed("jump"):
		
		if is_on_floor():
			velocity.y = jump_velocity
			last_wall = 0.0
		elif is_on_wall():
			var wall := get_wall_normal()
			if not is_equal_approx(wall.x , last_wall):
				velocity.y = jump_velocity
				velocity.x = wall.x * wall_push
				last_wall = wall.x
	#jei greiciau releasintas mygtukas sumazina velocity
	if Input.is_action_just_released("jump") and velocity.y < 0:
		velocity.y *= jump_mult
		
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
	if is_on_wall() and not is_on_floor():
		anim="wall"
	elif not is_on_floor():
		anim="jump"
	elif absf(velocity.x) > 0:
		anim="walk"
	
	if sprite.animation != anim or not sprite.is_playing():
		sprite.play(anim)
