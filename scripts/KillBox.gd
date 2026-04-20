extends Area2D
 
# Attach to an Area2D placed below the level (the "death floor").
# Any body in the "player" group that enters will be respawned.
#
# Suggested node setup:
#   KillBox (Area2D)
#   └── CollisionShape2D  ← wide rectangle spanning the level width
 
func _ready() -> void:
	body_entered.connect(_on_body_entered)
 
func _on_body_entered(body: Node2D) -> void:
	if body.is_in_group("player"):
		body.respawn()
 
