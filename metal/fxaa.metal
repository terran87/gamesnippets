#include <metal_stdlib>
using namespace metal;

// Fast approximate edge blur in screen space
float3 fxaa(sampler2D tex, float2 uv, float2 px) {
    float lumaN = luma(texture(tex, uv + float2(0, px.y)).rgb);
    float lumaE = luma(texture(tex, uv + float2(px.x, 0)).rgb);
    // ... compare neighbors, blend along edge direction  <-- screen-space AA
    return blended;
}
