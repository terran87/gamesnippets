# Immediate lines/boxes for visualization
def debug_draw_aabb(AABB b, Color c):
    drawLine(b.min,
        b.max.x,b.min.y,b.min.z}, c)
