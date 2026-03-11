extends Node

static var EMPTY = Color(0,0,0,0)

static func flood_fill(image: Image, tar_img: Image, seed_pos: Vector2i, set_color: Color):
	var width = image.get_width()
	var height = image.get_height()
	
	var stack = []
	stack.push_back(seed_pos)
	
	
	while not stack.is_empty():
		var pos = stack.pop_back()
		var x = pos.x
		var y = pos.y
		
		if x < 0 or x >= width or y < 0 or y >= height:
			continue
		
		
		if tar_img.get_pixel(x,y) != EMPTY:
			continue
		
		var left = x
		while left >= 0 and image.get_pixel(left, y) != set_color and tar_img.get_pixel(left,y) == EMPTY:
			left -= 1
		left += 1
		
		var right = x
		while right < width and image.get_pixel(right, y) != set_color and tar_img.get_pixel(right,y) == EMPTY:
			right += 1
		right -= 1
		
		for ix in range(left, right + 1):
			tar_img.set_pixel(ix, y, image.get_pixel(ix,y))
		
		_check_line(y - 1, left, right, width, height, set_color, image,tar_img, stack)
		_check_line(y + 1, left, right, width, height, set_color, image,tar_img, stack)
	

# 检查某一行，在 [left-1, right+1] 区间内寻找连续的可填充像素，并将其起始点入栈
static func _check_line(y: int, left: int, right: int, width: int, height: int, set_color: Color, image: Image, tar_img: Image, stack: Array):
	if y < 0 or y >= height:
		return
	
	var x = left - 1
	while x <= right + 1:
		if x >= 0 and x < width and tar_img.get_pixel(x,y) == EMPTY and image.get_pixel(x, y) != set_color:
			var start_x = x
			while x < width and tar_img.get_pixel(x,y) == EMPTY and image.get_pixel(x, y) != set_color:
				x += 1
			stack.push_back(Vector2i(start_x, y))
		else:
			x += 1

static func vertical_slice_by_color(src_image:Image, set_color:Color) -> Dictionary:
	var width = src_image.get_width()
	var height = src_image.get_height()
	var format = src_image.get_format()
	
	var left_image = Image.create(width, height, false, Image.FORMAT_RGBA8)
	var right_image = Image.create(width, height, false, Image.FORMAT_RGBA8)
	left_image.fill(EMPTY)
	right_image.fill(EMPTY)
	var flag = false;
	for y in range(height):
		for x in range(width):
			if src_image.get_pixel(x,y) == set_color:
				flag = true;
				for i in range(y):
					src_image.set_pixel(x,i,set_color)
				break;
		if flag:
			break;
	flag = false;
	for y in range(height-1,-1,-1):
		for x in range(width):
			if src_image.get_pixel(x,y) == set_color:
				flag = true;
				for i in range(y,height):
					src_image.set_pixel(x,i,set_color)
				break;
		if flag:
			break;
	src_image.save_png("res://1.png")

	flood_fill(src_image, left_image, Vector2(0,0), set_color)
	flood_fill(src_image, right_image, Vector2(width-1,height-1), set_color)
	return {"left":left_image, "right":right_image}
	
	
	
static func horizontal_slice_by_color(src_image:Image, set_color:Color) -> Dictionary:
	var width = src_image.get_width()
	var height = src_image.get_height()
	var format = src_image.get_format()
	
	var left_image = Image.create(width, height, false, Image.FORMAT_RGBA8)
	var right_image = Image.create(width, height, false, Image.FORMAT_RGBA8)
	left_image.fill(EMPTY)
	right_image.fill(EMPTY)
	var flag = false;
	for x in range(width):
		for y in range(height):
			if src_image.get_pixel(x,y) == set_color:
				flag = true;
				for i in range(x):
					src_image.set_pixel(i,y,set_color)
				break;
		if flag:
			break;
	flag = false;
	for x in range(width-1,-1,-1):
		for y in range(height):
			if src_image.get_pixel(x,y) == set_color:
				flag = true;
				for i in range(x,width):
					src_image.set_pixel(i,y,set_color)
				break;
		if flag:
			break;
	src_image.save_png("res://1.png")

	flood_fill(src_image, left_image, Vector2(0,0), set_color)
	flood_fill(src_image, right_image, Vector2(width-1,height-1), set_color)
	return {"left":left_image, "right":right_image}
	
