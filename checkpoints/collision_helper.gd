extends Node


static func is_point_in_area(area: Area2D, point: Vector2) -> bool:
	# 获取物理空间状态
	var space_state = area.get_world_2d().direct_space_state

	# 配置点查询参数
	var params = PhysicsPointQueryParameters2D.new()
	params.position = point
	params.collision_mask = area.collision_layer   # 只检测与 area 同层的物体
	params.collide_with_areas = true                # 需要检测 Area2D
	params.collide_with_bodies = false               # 不检测普通物理体

	# 执行查询
	var results = space_state.intersect_point(params)

	# 检查返回的碰撞结果中是否包含目标 area
	for result in results:
		if result.collider == area:
			return true
	return false


static func is_points_in_area(area: Area2D, line: Line2D) -> bool:
	for i in line.points:
		if(is_point_in_area(area,i)):
			return true;
	return false;
	
static func line2d_intersects_segment(line: Line2D, segment_shape: SegmentShape2D, seg_transform: Transform2D) -> bool:
	var pts = line.points
	
	# SegmentShape2D 的局部端点
	var s1 = seg_transform * segment_shape.a
	var s2 = seg_transform * segment_shape.b
	
	for i in range(pts.size() - 1):
		var a = line.to_global(pts[i])
		var b = line.to_global(pts[i + 1])
		
		if Geometry2D.segment_intersects_segment(a, b, s1, s2) != null:
			return true
	
	return false
