@group(0) @binding(0) var t_diffuse: texture_2d<f32>;
@group(0) @binding(1) var s_diffuse: sampler;

// Compute shader writes visible instance IDs
layout(local_size_x=64) in;
void main() {
    uint id = gl_GlobalInvocationID.x;
    if (inFrustum(instances[id].bounds))
        atomicAdd(visibleCount, 1), visibleIds[atomicAdd(...)] = id;  // <-- GPU decides
}
