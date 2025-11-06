extends CharacterBody2D

var speed := 100.0
var health := 3
var player_node: Node2D

func _ready():
	# Автоматическое движение вниз
	player_node = get_tree().get_first_node_in_group("player")
	# Убедитесь что коллайдер включен
	$CollisionShape2D.disabled = false
	$Area2D.area_entered.connect(_on_area_entered)

func _on_area_entered(area):
	# Проверить что это пуля игрока
	if area.is_in_group("player_bullets"):
		take_damage(area.damage)
		area.queue_free()  # Удалить пулю

func _physics_process(_delta):
	if player_node:
		# Вычислить направление к игроку
		var direction = (player_node.global_position - global_position).normalized()
		velocity = direction * speed
		move_and_slide()

func take_damage(damage):
	health -= damage
	if health <= 0:
		die()

func die():
	# Уведомить GameManager о смерти
	get_tree().call_group("game_manager", "on_enemy_died")
	queue_free()
