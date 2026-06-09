cbuffer Constants : register(b0) { float4 params; };

// Compute shader writes visible instance IDs
layout(local_size_x=64) in;
void main() {
    uint id = gl_GlobalInvocationID.x;
    if (inFrustum(instances[id].bounds))
        atomicAdd(visibleCount, 1), visibleIds[atomicAdd(...)] = id;  // <-- GPU decides
}
