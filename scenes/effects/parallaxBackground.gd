extends Node2D

func _process(_delta):
	var camera = get_viewport().get_camera_2d()
	if camera:
		global_position = camera.global_position
		rotation = 0  # Фиксируем rotation
