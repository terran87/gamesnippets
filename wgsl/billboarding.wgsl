@group(0) @binding(0) var t_diffuse: texture_2d<f32>;
@group(0) @binding(1) var s_diffuse: sampler;

// Sprite always faces camera
void billboardMatrix(vec3<f32> pos, vec3<f32> camPos, mat4& out) {
    vec3<f32> forward = normalize(camPos - pos);
    vec3<f32> up = {0, 1, 0};
    vec3<f32> right = normalize(cross(up, forward));
    up = cross(forward, right);
    out = mat3FromAxes(right, up, forward, pos);  // <-- camera-facing quad
}
