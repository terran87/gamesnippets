// Ray/grid check for unobstructed view
bool hasLOS(Vec3 from, Vec3 to) {
    Ray r(from, normalize(to - from));
    f32 dist = length(to - from);
    return !raycastStatic(r, dist);  // <-- blocked by walls?
}
