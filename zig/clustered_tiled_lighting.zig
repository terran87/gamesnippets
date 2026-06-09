// Assign lights to screen tiles/clusters
fn buildLightClusters(i32 tileX, i32 tileY, f32 zNear, f32 zFar) {
    uint lightList[256];
    i32 count = 0;
    for (lights) |*const| L {
        if (L.intersects(tileFrustum(tileX, tileY, zNear, zFar)))
            lightList[count++] = L.id;
}  // <-- only relevant lights per tile
    storeCluster(tileX, tileY, lightList, count);
}
