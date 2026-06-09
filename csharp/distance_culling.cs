// Drop objects beyond max render distance
void cullByDistance(Vec3 cam, float maxDist, List<Entity>& e) {
    float maxD2 = maxDist * maxDist;
    e.erase(std::remove_if(e.begin(), e.end(), [&](ref Entity x) {
        return distSq(cam, x.pos) > maxD2;  // <-- far clip
    }), e.end());
}
