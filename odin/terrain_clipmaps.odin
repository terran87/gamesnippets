// Nested LOD rings around camera
updateClipmaps :: proc(vec3 cam) {
    for (int ring = 0; ring < levels; ++ring)
        clipmap[ring].center = snapToGrid(cam, ringScale(ring));  // <-- concentric LOD
}
