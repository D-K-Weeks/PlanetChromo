extends Node

# Add as Autoload in Project > Project Settings > Autoload, named "ColorRevealManager".
#
# All ColorZone nodes register themselves here on _ready().
# When a zone is revealed, it calls zone_revealed() and the manager
# recalculates the percentage and emits percentage_updated.

signal percentage_updated(percent: float)

var _total_zones: int = 0
var _revealed_zones: int = 0

func register_zone() -> void:
	_total_zones += 1

func zone_revealed() -> void:
	_revealed_zones += 1
	var percent := 0.0
	if _total_zones > 0:
		percent = float(_revealed_zones) / float(_total_zones) * 100.0
	emit_signal("percentage_updated", percent)

func get_percentage() -> float:
	if _total_zones == 0:
		return 0.0
	return float(_revealed_zones) / float(_total_zones) * 100.0
