extends Sprite2D


var collision_helper = preload("res://checkpoints/collision_helper.gd")
func check(line: Line2D) -> bool:
	return !collision_helper.is_points_in_area($Area2D,line)
