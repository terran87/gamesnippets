-- Assign lights to screen tiles/clusters
function buildLightClusters(int tileX, int tileY, float zNear, float zFar) 
    uint lightList[256];
    int count = 0;
    for _, L in ipairs(lights) 
        if (L.intersects(tileFrustum(tileX, tileY, zNear, zFar)))
            lightList[count++] = L.id;
  -- <-- only relevant lights per tile
    storeCluster(tileX, tileY, lightList, count);
