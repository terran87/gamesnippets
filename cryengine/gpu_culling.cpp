// Compute shader writes visible instance IDs
layout(local_size_x=64) in;
void Cmain::Execute() {
    uint id = gl_GlobalInvocationID.x;
    if (inFrustum(instances[id].bounds))
        atomicAdd(visibleCount, 1), visibleIds[atomicAdd(...)] = id;  // <-- GPU decides
}
