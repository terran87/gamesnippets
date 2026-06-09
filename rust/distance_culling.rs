// Drop objects beyond max render distance
fn cullByDistance(Vec3 cam, f32 maxDist, Vec<Entity>& e) {
    f32 maxD2 = maxDist * maxDist;
    e.erase(retain_mut(e.begin(), e.end(), [&](&mut Entity x) {
        return distSq(cam, x.pos) > maxD2;  // <-- far clip
    }), e.end());
}
