# Assign lights to screen tiles/clusters
def build_light_clusters(int tileX, int tileY, float zNear, float zFar):
    uint lightList[256]
    int count = 0
    for L in lights:
        if L.intersects(tileFrustum(tileX, tileY, zNear, zFar)):
            lightList[count++] = L.id  # <-- only relevant lights per tile
            storeCluster(tileX, tileY, lightList, count)
