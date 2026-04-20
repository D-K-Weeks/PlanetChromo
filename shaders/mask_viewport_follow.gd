extends SubViewport

func _process(_delta):
	# get_parent().get_viewport() grabs your main game window
	var main_viewport = get_parent().get_viewport()
	
	# Force this viewport's rendering math to be identical to the main window
	canvas_transform = main_viewport.canvas_transform
