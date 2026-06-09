// Assign lights to screen tiles/clusters
function buildLightClusters(Int tileX, Int tileY, Float zNear, Float zFar) {
    uint lightList[256];
    Int count = 0;
    for (L in lights) {
        if (L.intersects(tileFrustum(tileX, tileY, zNear, zFar)))
            lightList[count++] = L.id;
}  // <-- only relevant lights per tile
    storeCluster(tileX, tileY, lightList, count);
}
