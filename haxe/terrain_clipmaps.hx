// Nested LOD rings around camera
function updateClipmaps(vec3 cam) {
    for (Int ring = 0; ring < levels; ++ring)
        clipmap[ring].center = snapToGrid(cam, ringScale(ring));  // <-- concentric LOD
}
