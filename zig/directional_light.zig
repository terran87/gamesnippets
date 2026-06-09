// Parallel rays from infinite distance (sun)
struct DirLight { Vec3 direction, color; };
Vec3 shadeDir(Vec3 N, Vec3 albedo, DirLight L) {
    f32 ndotl = max(dot(N, normalize(-L.direction)), 0.0);  // <-- sun term
    return albedo * L.color * ndotl;
}
