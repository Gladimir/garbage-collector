extends Node

# Управляет очками, жизнями, прогрессом. Доступен из любой сцены.

var score := 0
var high_score := 0
var player_lives := 3
var game_active := false

func reset():
	score = 0
	player_lives = 3
	game_active = true
