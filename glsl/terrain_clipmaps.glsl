#version 330 core

// Nested LOD rings around camera
void updateClipmaps(vec3 cam) {
    for (int ring = 0; ring < levels; ++ring)
        clipmap[ring].center = snapToGrid(cam, ringScale(ring));  // <-- concentric LOD
}
