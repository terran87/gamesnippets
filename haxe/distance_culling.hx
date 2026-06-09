// Drop objects beyond max render distance
function cullByDistance(Vec3 cam, Float maxDist, Array<Entity>& e) {
    Float maxD2 = maxDist * maxDist;
    e.erase(std::remove_if(e.begin(), e.end(), [&](Entity& x) {
        return distSq(cam, x.pos) > maxD2;  // <-- far clip
    }), e.end());
}
