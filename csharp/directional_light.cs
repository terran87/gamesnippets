// Parallel rays from infinite distance (sun)
struct DirLight { Vector3 direction, color; };
Vector3 shadeDir(Vector3 N, Vector3 albedo, DirLight L) {
    float ndotl = max(dot(N, normalize(-L.direction)), 0.0);  // <-- sun term
    return albedo * L.color * ndotl;
}
