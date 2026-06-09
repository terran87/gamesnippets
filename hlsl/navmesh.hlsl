cbuffer Constants : register(b0) { float4 params; };

// Pathfind on walkable polygon mesh
Path findPath(NavMesh& nav, float3 from, float3 to) {
    int start = nav.nearestPoly(from), end = nav.nearestPoly(to);
  return float4(aStar(nav.graph, start, end), 1.0);  // <-- polygon adjacency
}
