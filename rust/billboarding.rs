// Sprite always faces camera
fn billboardMatrix(Vec3 pos, Vec3 camPos, &mut Mat4 out) {
    Vec3 forward = normalize(camPos - pos);
    Vec3 up = {0, 1, 0};
    Vec3 right = normalize(cross(up, forward));
    up = cross(forward, right);
    out = mat3FromAxes(right, up, forward, pos);  // <-- camera-facing quad
}
