extends Node2D

# 当前正在绘制的线条
@onready var current_line: Line2D = $Pen
@onready var broken_L: Sprite2D = $AnchorL/BrokenL
@onready var broken_R: Sprite2D = $AnchorR/BrokenR

@export var is_vertical: bool = true
@export var enabled = false
# 画笔宽度
var brush_width: float = 4.0
# 线条颜色
var brush_color: Color = Color.RED

var drawing: bool = false;
var red_flag: bool = false;

var image_cutter = preload("res://script/utils/image_cutter.gd")
var collision_helper = preload("res://checkpoints/collision_helper.gd")

signal finish;
signal do_anim;
func _input(event: InputEvent) -> void:
	if(!enabled): return ;
	if event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT:
		if event.pressed:
			start_new_line(event.position)
		else:
			finish_line()
		
	if event is InputEventMouseMotion:
		if drawing:
			add_point_to_line(event.position)

# 开始一条新线条
func start_new_line(pos: Vector2) -> void:
	current_line.clear_points()
	current_line.width = brush_width
	current_line.default_color = brush_color
	current_line.begin_cap_mode = Line2D.LINE_CAP_ROUND  
	current_line.end_cap_mode = Line2D.LINE_CAP_ROUND
	current_line.joint_mode = Line2D.LINE_JOINT_ROUND     
	current_line.add_point(pos)                          
	drawing = true;
	red_flag = false;

# 向当前线条添加点
func add_point_to_line(pos: Vector2) -> void:
	
	if current_line:
		current_line.add_point(pos)

# 结束当前线条
func finish_line() -> void:
	drawing = false;
	var f1 = collision_helper.is_point_in_area($Start/Area2D,current_line.points[0]) && \
		 collision_helper.is_point_in_area($End/Area2D,current_line.points[-1])
	var f2 = collision_helper.is_point_in_area($End/Area2D,current_line.points[0]) && \
		 collision_helper.is_point_in_area($Start/Area2D,current_line.points[-1])
	if  (f1 || f2) && $CheckpointsHolder.check(current_line):
		finish.emit();
	else:
		current_line.clear_points();
	pass

func on_finish():
	var i:Image = get_viewport().get_texture().get_image()
	var res:Dictionary
	if(is_vertical):
		res = image_cutter.vertical_slice_by_color(i, brush_color)
	else:
		res = image_cutter.horizontal_slice_by_color(i, brush_color)
	$Board.hide()
	$Start.hide()
	$End.hide()
	$Pen.hide()
	$Decoration.hide()
	$CheckpointsHolder.hide()
	broken_L.texture = ImageTexture.create_from_image(res["left"])
	broken_L.show()
	broken_R.texture = ImageTexture.create_from_image(res["right"])
	broken_R.show()
	res["left"].save_png("res://2.png")
	res["right"].save_png("res://3.png")
	do_anim.emit()
