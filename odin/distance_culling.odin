// Drop objects beyond max render distance
cullByDistance :: proc(Vec3 cam, f32 maxDist, [dynamic]Entity& e) {
    f32 maxD2 = maxDist * maxDist;
    e.erase(std::remove_if(e.begin(), e.end(), [&](Entity& x) {
        return distSq(cam, x.pos) > maxD2;  // <-- far clip
    }), e.end());
}
