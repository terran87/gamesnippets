// Drop objects beyond max render distance
// CPU-side technique — pseudo-code in shader comment form
// void cullByDistance(Vec3 cam, float maxDist, std::vector<Entity>& e) {
//     float maxD2 = maxDist * maxDist;
//     e.erase(std::remove_if(e.begin(), e.end(), [&](Entity& x) {
//         return distSq(cam, x.pos) > maxD2;  // <-- far clip
//     }), e.end());
// }