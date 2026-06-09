#include <metal_stdlib>
using namespace metal;

// Cone-shaped point light
float spotAtten(float3 L, float3 spotDir, float inner, float outer) {
    float theta = dot(normalize(L), normalize(-spotDir));
    return clamp((theta - outer) / (inner - outer), 0, 1);  // <-- cone falloff
}
