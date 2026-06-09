#include <metal_stdlib>
using namespace metal;

// Pathfind on walkable polygon mesh
Path findPath(NavMesh& nav, float3 from, float3 to) {
    int start = nav.nearestPoly(from), end = nav.nearestPoly(to);
  return aStar(nav.graph, start, end);  // <-- polygon adjacency
}
