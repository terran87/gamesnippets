// Sprite always faces camera
void billboardMatrix(Vector3 pos, Vector3 camPos, ref Matrix4x4 out) {
    Vector3 forward = normalize(camPos - pos);
    Vector3 up = {0, 1, 0};
    Vector3 right = normalize(cross(up, forward));
    up = cross(forward, right);
    out = mat3FromAxes(right, up, forward, pos);  // <-- camera-facing quad
}
