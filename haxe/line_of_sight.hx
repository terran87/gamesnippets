// Ray/grid check for unobstructed view
Bool hasLOS(vec3 from, vec3 to) {
    Ray r(from, normalize(to - from));
    Float dist = length(to - from);
    return !raycastStatic(r, dist);  // <-- blocked by walls?
}
