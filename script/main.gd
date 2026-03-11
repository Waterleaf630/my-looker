extends Node2D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	Input.set_custom_mouse_cursor(load("res://assets/cursor.png"),Input.CURSOR_ARROW,
		Vector2(20,7))
	
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass



func _on_paint_board_0_do_anim() -> void:
	$PaintBoard2.show()
	$PaintBoard2.enabled = true;
	$PaintBoard0.enabled = false;
	pass # Replace with function body.

  	
func _on_paint_board_2_finish() -> void:
	$PaintBoard0.hide()
	pass # Replace with function body.


func _on_area_2d_mouse_entered() -> void:
	$PaintBoard0.show()
	$PaintBoard0.enabled = true;
	$Bg.hide()
	$CursorPlaceholder.hide()
	
