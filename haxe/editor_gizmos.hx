// Translate/rotate/scale handles in viewport
function drawGizmo(Transform& t, GizmoMode mode) {
    if (mode == Translate) drawAxisArrows(t.pos);
    if (draggingAxis) t.pos += axisDelta(mouseDelta);  // <-- manipulator
}
