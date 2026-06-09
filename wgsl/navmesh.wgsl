@group(0) @binding(0) var t_diffuse: texture_2d<f32>;
@group(0) @binding(1) var s_diffuse: sampler;

// Pathfind on walkable polygon mesh
Path findPath(NavMesh& nav, vec3<f32> from, vec3<f32> to) {
    int start = nav.nearestPoly(from), end = nav.nearestPoly(to);
  return aStar(nav.graph, start, end);  // <-- polygon adjacency
}
