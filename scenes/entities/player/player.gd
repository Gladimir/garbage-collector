extends CharacterBody2D

@export var speed := 300.0
@export var fire_cooldown := 0.15
var _can_shoot := true

@onready var gun_position = $GunPosition
@onready var shoot_cooldown = $ShootCooldown

func _physics_process(_delta):
	# Движение
	var input_dir = Vector2(
		Input.get_action_strength("move_right") - Input.get_action_strength("move_left"),
		Input.get_action_strength("move_down") - Input.get_action_strength("move_up")
	)
	
	velocity = input_dir.normalized() * speed
	
	if input_dir.length() > 0:
		rotation = input_dir.angle()
	
	move_and_slide()
	
	# Стрельба
	if Input.is_action_pressed("shoot") and _can_shoot:
		_shoot()

func _shoot():
	_can_shoot = false
	
	shoot_cooldown.start(fire_cooldown)
	
	var bullet = preload("res://scenes/entities/bullets/player_bullet.tscn").instantiate()
	bullet.global_position = gun_position.global_position
	var mouse_pos = get_global_mouse_position()
	bullet.direction = (mouse_pos - global_position).normalized()
	get_tree().current_scene.add_child(bullet)
	

func _on_shoot_cooldown_timeout():
	_can_shoot = true
