# Translate/rotate/scale handles in viewport
func draw_gizmo(Transform& t, GizmoMode mode) -> void:
	if (mode == Translate) drawAxisArrows(t.pos)
	if (draggingAxis) t.pos += axisDelta(mouseDelta)  # <-- manipulator
