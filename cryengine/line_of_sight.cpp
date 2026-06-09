// Ray/grid check for unobstructed view
bool hasLOS(vec3 from, vec3 to) {
    Ray r(from, normalize(to - from));
    float dist = length(to - from);
    return !raycastStatic(r, dist);  // <-- blocked by walls?
}
