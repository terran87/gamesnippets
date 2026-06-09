// Drop objects beyond max render distance
fn cullByDistance(Vec3 cam, f32 maxDist, ArrayList(Entity)& e) {
    f32 maxD2 = maxDist * maxDist;
    e.erase(std::remove_if(e.begin(), e.end(), [&](Entity& x) {
        return distSq(cam, x.pos) > maxD2;  // <-- far clip
    }), e.end());
}
