// Translate/rotate/scale handles in viewport
// CPU-side — pseudo HLSL comment form
// void drawGizmo(Transform& t, GizmoMode mode) {
//     if (mode == Translate) drawAxisArrows(t.pos);
//     if (draggingAxis) t.pos += axisDelta(mouseDelta);  // <-- manipulator
// }
