extends Area2D

# Attach to an Area2D placed at the end of the level.
# Emits level_complete when the player crosses it.
#
# Connect this signal in your GameManager or UI node:
#   FinishLine.level_complete.connect(_on_level_complete)

signal level_complete

func _ready() -> void:
	body_entered.connect(_on_body_entered)

func _on_body_entered(body: Node2D) -> void:
	if body.is_in_group("player"):
		emit_signal("level_complete")
		# Optional: freeze the player, play a fanfare, load next scene, etc.
		# get_tree().change_scene_to_file("res://scenes/NextLevel.tscn")
