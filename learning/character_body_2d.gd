extends CharacterBody2D

@export var max_speed: float = 400.0
@export var acceleration: float = 1500.0
@export var friction: float = 1200.0
@export var bullet_scene: PackedScene
@export var knife_swing_scene: PackedScene

@onready var weapon = $Weapon
@onready var muzzle = $Weapon/Muzzle

func _physics_process(delta):
	# --- MOVEMENT ---
	var direction = Input.get_vector("move_left", "move_right", "move_up", "move_down")
	if direction != Vector2.ZERO:
		velocity = velocity.move_toward(direction * max_speed, acceleration * delta)
	else:
		velocity = velocity.move_toward(Vector2.ZERO, friction * delta)
	move_and_slide()
	
	# --- AIMING (selalu aktif) ---
	weapon.look_at(get_global_mouse_position())
	
	# --- SHOOTING (klik kanan) ---
	if Input.is_action_just_pressed("shoot"):
		shoot()
	
	# --- MELEE (klik kiri) ---
	if Input.is_action_just_pressed("attack"):
		attack()

func attack():
	var effect = knife_swing_scene.instantiate()
	effect.global_position = global_position
	effect.look_at(get_global_mouse_position())
	get_tree().root.add_child(effect)

func shoot():
	var bullet = bullet_scene.instantiate()
	bullet.global_position = muzzle.global_position
	bullet.direction = bullet.global_position.direction_to(get_global_mouse_position())
	bullet.look_at(get_global_mouse_position())
	get_tree().root.add_child(bullet)
