extends Sprite2D


var collision_helper = preload("res://checkpoints/collision_helper.gd")
func check(line: Line2D) -> bool:
	var t1:int = collision_helper.line2d_intersects_segment(line,$E1/CollisionShape2D.shape,$E1/CollisionShape2D.global_transform)
	var t2:int = collision_helper.line2d_intersects_segment(line,$E2/CollisionShape2D.shape,$E2/CollisionShape2D.global_transform)
	var t3:int = collision_helper.line2d_intersects_segment(line,$E3/CollisionShape2D.shape,$E3/CollisionShape2D.global_transform)
	return t1+t2+t3 == 2
