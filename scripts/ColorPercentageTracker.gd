extends Node

# Attach this script to any persistent node in your scene (e.g. the Node2D
# parent of your TileMapLayers, or a dedicated autoload).
#
# Assign your MaskViewport in the Inspector via the export variable.
# The tracker samples the viewport's rendered image every `sample_interval`
# seconds and counts how many pixels are revealed (red channel > threshold).

@export var mask_viewport: SubViewport
@export var sample_interval: float = 0.5  # How often to recalculate (seconds)
@export var reveal_threshold: float = 0.1  # Pixels above this value count as revealed

var revealed_percent: float = 0.0
signal percentage_updated(percent: float)

var _timer: float = 0.0

func _process(delta: float) -> void:
	_timer += delta
	if _timer >= sample_interval:
		_timer = 0.0
		_sample_mask()

func _sample_mask() -> void:
	if not mask_viewport:
		push_warning("ColorPercentageTracker: mask_viewport is not assigned.")
		return

	# Ask the SubViewport to capture its current rendered frame
	var image: Image = mask_viewport.get_texture().get_image()
	if image == null or image.is_empty():
		return

	# Shrink the image before counting — much faster, still accurate enough
	var sample_width := 128
	var sample_height := 128
	image.resize(sample_width, sample_height, Image.INTERPOLATE_BILINEAR)

	var total_pixels := sample_width * sample_height
	var revealed_pixels := 0

	for y in sample_height:
		for x in sample_width:
			var pixel: Color = image.get_pixel(x, y)
			# The mask is painted white where revealed; shader reads the red channel
			if pixel.r > reveal_threshold:
				revealed_pixels += 1

	revealed_percent = float(revealed_pixels) / float(total_pixels) * 100.0
	emit_signal("percentage_updated", revealed_percent)
