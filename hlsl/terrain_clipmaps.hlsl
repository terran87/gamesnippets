cbuffer Constants : register(b0) { float4 params; };

// Nested LOD rings around camera
void updateClipmaps(float3 cam) {
    for (int ring = 0; ring < levels; ++ring)
        clipmap[ring].center = snapToGrid(cam, ringScale(ring));  // <-- concentric LOD
}
