extends Area2D

# Basic enemy that sends the player back to the last checkpoint on contact.
# Attach to an Area2D with a CollisionShape2D (and an AnimatedSprite2D if desired).
#
# For a moving enemy, change the base class to CharacterBody2D and add
# movement logic in _physics_process().

func _ready() -> void:
	body_entered.connect(_on_body_entered)

func _on_body_entered(body: Node2D) -> void:
	if body.is_in_group("player"):
		body.respawn()
