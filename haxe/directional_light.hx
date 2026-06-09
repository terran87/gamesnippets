// Parallel rays from infinite distance (sun)
struct DirLight { vec3 direction, color; };
vec3 shadeDir(vec3 N, vec3 albedo, DirLight L) {
    Float ndotl = max(dot(N, normalize(-L.direction)), 0.0);  // <-- sun term
    return albedo * L.color * ndotl;
}
