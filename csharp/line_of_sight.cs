// Ray/grid check for unobstructed view
bool hasLOS(Vector3 from, Vector3 to) {
    Ray r(from, normalize(to - from));
    float dist = length(to - from);
    return !raycastStatic(r, dist);  // <-- blocked by walls?
}
