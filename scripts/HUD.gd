extends CanvasLayer

# Suggested node setup:
#   HUD (CanvasLayer)  ← this script
#   └── Label           ← named "PercentLabel"
#
# Drag your BrushTrail (Line2D) node into the `brush_trail` export slot.

@export var brush_trail: Node
@onready var percent_label: Label = $PercentLabel

func _ready() -> void:
	if brush_trail and brush_trail.has_signal("percentage_updated"):
		brush_trail.percentage_updated.connect(_on_percentage_updated)
	percent_label.text = "Revealed: 0%"

func _on_percentage_updated(percent: float) -> void:
	percent_label.text = "Revealed: %d%%" % int(percent)
