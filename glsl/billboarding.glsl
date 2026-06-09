#version 330 core

// Sprite always faces camera
void billboardMatrix(vec3 pos, vec3 camPos, mat4& out) {
    vec3 forward = normalize(camPos - pos);
    vec3 up = {0, 1, 0};
    vec3 right = normalize(cross(up, forward));
    up = cross(forward, right);
    out = mat3FromAxes(right, up, forward, pos);  // <-- camera-facing quad
}
