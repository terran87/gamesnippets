#include <metal_stdlib>
using namespace metal;

// Parallel projection (no perspective)
mat4 ortho(float l, float r, float b, float t, float n, float f) {
    return { 2/(r-l), 0,0,-(r+l)/(r-l),
             0, 2/(t-b), 0,-(t+b)/(t-b),  // <-- no foreshortening
             0,0,-2/(f-n), -(f+n)/(f-n), 0,0,0,1 };
}
