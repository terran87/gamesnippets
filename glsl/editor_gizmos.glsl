// Translate/rotate/scale handles in viewport
// CPU-side technique — pseudo-code in shader comment form
// void drawGizmo(Transform& t, GizmoMode mode) {
//     if (mode == Translate) drawAxisArrows(t.pos);
//     if (draggingAxis) t.pos += axisDelta(mouseDelta);  // <-- manipulator
// }