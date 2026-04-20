extends Camera2D

@export var main_camera: Camera2D

func _process(_delta):
	if main_camera:
		global_position = main_camera.global_position
