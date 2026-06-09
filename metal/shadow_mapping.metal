#include <metal_stdlib>
using namespace metal;

// Render depth from light, compare in shader
float shadow(float4 lightClip, sampler2D shadowMap) {
    float3 proj = lightClip.xyz / lightClip.w * 0.5 + 0.5;
    float closest = texture(shadowMap, proj.xy).r;
    return proj.z - bias > closest ? 0.0 : 1.0;  // <-- depth compare
}
