extends Node2D

func check(line: Line2D) -> bool:
	for i in get_children():
		if(!i.check(line)): return false;
	return true;
