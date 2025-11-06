extends Area2D

var speed := 500.0
var damage := 1
var direction := Vector2.UP

func _ready():
	add_to_group("player_bullets")

func _physics_process(delta):
	global_position += direction * speed * delta
	# Автоудаление при выходе за экран
	if global_position.y < -100:
		queue_free()
