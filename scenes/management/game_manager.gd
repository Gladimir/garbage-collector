extends Node

# Прикреплен к Main.tscn. Управляет волнами, спавном, состоянием уровня.

@export var enemy_waves: Array
@onready var player = $Player

func _ready():
	GameState.reset()
	$RespawnTimer.timeout.connect(_spawn_enemy)
	$RespawnTimer.start(2.0)

func _spawn_enemy():
	print("Попытка респавна врага")
	var enemy = preload("res://scenes/entities/enemies/enemy_basic.tscn").instantiate()
	
	# Случайная позиция сверху экрана
	var viewport_size = get_viewport().get_visible_rect().size
	var spawn_x = randf_range(50, viewport_size.x - 50)
	enemy.position = Vector2(spawn_x, -30)
	
	add_child(enemy)
	print("Враг заспавнен: ", enemy)

func _on_spawn_timer_timeout():
	var enemy = preload("res://scenes/entities/enemies/enemy_basic.tscn").instantiate()
	enemy.position = Vector2(randf_range(50, 270), -50)
	add_child(enemy)

func _on_player_died():
	GameState.game_active = false
	# Показать экран Game Over
