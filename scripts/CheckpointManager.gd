extends Node
 
# Stores the position the player will respawn at.
# Set this as an Autoload in Project > Project Settings > Autoload.
 
var checkpoint_position: Vector2 = Vector2.ZERO
 
func set_checkpoint(pos: Vector2) -> void:
	checkpoint_position = pos
 
func get_checkpoint() -> Vector2:
	return checkpoint_position
 
