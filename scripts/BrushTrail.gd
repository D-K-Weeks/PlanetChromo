extends Line2D

# Replaces your existing BrushTrail.gd.
# Maintains a persistent Image the same size as the full level and paints
# a filled circle every time the player moves min_distance pixels.
# Revealed pixel count is tracked incrementally — it never goes down.

@export var player: Node2D
@export var brush_radius: int = 300        # Match your visual brush radius
@export var min_distance: float = 5.0      # Minimum movement before a new stamp

# Full level dimensions in pixels (562 tiles * 16px, 70 tiles * 18px)
const LEVEL_WIDTH  := 2000
const LEVEL_HEIGHT := 400

# --- internal state ---
var _mask_image: Image
var _total_pixels: int = LEVEL_WIDTH * LEVEL_HEIGHT
var _revealed_pixels: int = 0
var _last_stamp_pos: Vector2 = Vector2(-9999, -9999)
var revealed_percent: float = 0.0

signal percentage_updated(percent: float)

func _ready() -> void:
	_mask_image = Image.create(LEVEL_WIDTH, LEVEL_HEIGHT, false, Image.FORMAT_L8)
	_mask_image.fill(Color(0, 0, 0))
	print("Player start pos: ", player.global_position)  # add this

func _process(_delta: float) -> void:
	if not player:
		return

	var pos := player.global_position

	# Add visual point to the Line2D trail (your original logic)
	if get_point_count() == 0:
		add_point(pos)
		_stamp(pos)
		return

	if _last_stamp_pos.distance_to(pos) > min_distance:
		add_point(pos)
		_stamp(pos)

func _stamp(world_pos: Vector2) -> void:
	_last_stamp_pos = world_pos

	# Convert world position to pixel coordinates on the mask image.
	# Assumes the level starts at world origin (0, 0).
	# If your level is offset, subtract the top-left world position here.
	var cx: int = int(world_pos.x)
	var cy: int = int(world_pos.y)
	
	
	var r := brush_radius
	var newly_revealed := 0

	# Iterate over the bounding box of the circle
	for dy in range(-r, r + 1):
		var py := cy + dy
		if py < 0 or py >= LEVEL_HEIGHT:
			continue
		# Chord half-width at this row
		var half_w := int(sqrt(float(r * r - dy * dy)))
		for dx in range(-half_w, half_w + 1):
			var px := cx + dx
			if px < 0 or px >= LEVEL_WIDTH:
				continue
			# Only count pixels we haven't revealed yet
			if _mask_image.get_pixel(px, py).r < 0.5:
				_mask_image.set_pixel(px, py, Color.WHITE)
				newly_revealed += 1
	print("Stamping at: ", world_pos, " | Revealed so far: ", _revealed_pixels, " / ", _total_pixels)

	if newly_revealed > 0:
		_revealed_pixels += newly_revealed
		revealed_percent = float(_revealed_pixels) / float(_total_pixels) * 100.0
		emit_signal("percentage_updated", revealed_percent)
