extends Node2D


@export var type:int = 0;
func on_do_anim():
	var tween = create_tween();
	if(type == 0):
		tween.tween_property(self, "position", position + Vector2(1000,0), 1.5)
	elif type == 1:
		tween.tween_property(self, "position", position + Vector2(0,1000), 1.5)
		
