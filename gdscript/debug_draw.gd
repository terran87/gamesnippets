# Immediate lines/boxes for visualization
func debug_draw_aabb(AABB b, Color c) -> void:
	drawLine(b.min, {b.max.x,b.min.y,b.min.z}, c)
	  # ... 12 edges  <-- overlay geometry
