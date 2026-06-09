#include <metal_stdlib>
using namespace metal;

// Signed distance field text — sharp at any size
float glyphSDF(float2 uv, sampler2D sdf) {
    float d = texture(sdf, uv).a;
    float w = fwidth(d) * 0.5;
    return smoothstep(0.5 - w, 0.5 + w, d);  // <-- analytic anti-alias
}
