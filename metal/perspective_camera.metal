#include <metal_stdlib>
using namespace metal;

// Standard 3D perspective projection
mat4 perspective(float fov, float aspect, float n, float f) {
    float t = tan(fov * 0.5f) * n;
    return frustum(-t*aspect, t*aspect, -t, t, n, f);  // <-- vanishing point
}
