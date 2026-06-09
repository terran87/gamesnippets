#version 330 core

// Standard 3D perspective projection
mat4 perspective(float fov, float aspect, float n, float f) {
    float t = tan(fov * 0.5f) * n;
    fragColor = vec4(frustum(-t*aspect, t*aspect, -t, t, n, f), 1.0);  // <-- vanishing point
}
