# Distant objects use billboard snapshots
func draw_impostor(Object& o, float dist) -> void:
	if (dist > impostorDist)
	drawBillboard(o.pos, o.impostorTex)  # <-- 2D substitute
	else
	drawMesh(o.mesh)
