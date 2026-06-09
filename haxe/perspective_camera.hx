// Standard 3D perspective projection
mat4 perspective(Float fov, Float aspect, Float n, Float f) {
    Float t = tan(fov * 0.5f) * n;
    return frustum(-t*aspect, t*aspect, -t, t, n, f);  // <-- vanishing point
}
