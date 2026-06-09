// Assign lights to screen tiles/clusters
// CPU-side technique — pseudo-code in shader comment form
// void buildLightClusters(int tileX, int tileY, float zNear, float zFar) {
//     uint lightList[256];
//     int count = 0;
//     for (auto& L : lights) {
//         if (L.intersects(tileFrustum(tileX, tileY, zNear, zFar)))
//             lightList[count++] = L.id;
// }  // <-- only relevant lights per tile
//     storeCluster(tileX, tileY, lightList, count);
// }