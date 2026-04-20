extends Area2D

# Attach to an Area2D with a CollisionShape2D.
# When the player walks through, this becomes the new respawn point.
#
# Suggested node setup:
#   Checkpoint (Area2D)
#   ├── CollisionShape2D
#   └── AnimatedSprite2D  ← optional visual (flag, orb, etc.)

@export var respawn_offset: Vector2 = Vector2(0, -32)  # Spawn slightly above the checkpoint

var _activated := false

func _ready() -> void:
	body_entered.connect(_on_body_entered)

func _on_body_entered(body: Node2D) -> void:
	if _activated:
		return
	if body.is_in_group("player"):
		_activated = true
		CheckpointManager.set_checkpoint(global_position + respawn_offset)
		# Optional: play an activation animation or sound here
		# $AnimatedSprite2D.play("activated")
