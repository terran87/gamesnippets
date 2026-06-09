// Standard 3D perspective projection
mat4 perspective(f32 fov, f32 aspect, f32 n, f32 f) {
    f32 t = tan(fov * 0.5f) * n;
    return frustum(-t*aspect, t*aspect, -t, t, n, f);  // <-- vanishing point
}
