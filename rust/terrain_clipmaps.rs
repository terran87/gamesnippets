// Nested LOD rings around camera
fn updateClipmaps(Vec3 cam) {
    for (i32 ring = 0; ring < levels; ++ring)
        clipmap[ring].center = snapToGrid(cam, ringScale(ring));  // <-- concentric LOD
}
