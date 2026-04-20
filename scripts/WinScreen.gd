extends CanvasLayer

# Suggested node setup:
#   WinScreen (CanvasLayer)  ← this script
#   └── PanelContainer
#       └── VBoxContainer
#           ├── Label   ← named "TitleLabel"
#           ├── Label   ← named "PercentLabel"
#           └── Button  ← named "RestartButton"
#
# In the Inspector, assign:
#   - finish_line  → your FinishLine Area2D node
#   - brush_trail  → your BrushTrail Line2D node

@export var finish_line: Area2D
@export var brush_trail: Node

@onready var title_label: Label     = $PanelContainer/VBoxContainer/TitleLabel
@onready var percent_label: Label   = $PanelContainer/VBoxContainer/PercentLabel
@onready var restart_button: Button = $PanelContainer/VBoxContainer/RestartButton

func _ready() -> void:
	hide()  # Hidden until the player finishes

	if finish_line:
		finish_line.level_complete.connect(_on_level_complete)

	restart_button.pressed.connect(_on_restart_pressed)

func _on_level_complete() -> void:
	var percent: float = 0.0
	if brush_trail:
		percent = (brush_trail as Line2D).revealed_percent

	title_label.text = "Level Complete!"
	percent_label.text = "Color Revealed: %d%%" % int(percent)

	show()
	get_tree().paused = true

func _on_restart_pressed() -> void:
	get_tree().paused = false
	get_tree().reload_current_scene()
