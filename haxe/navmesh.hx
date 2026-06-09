// Pathfind on walkable polygon mesh
Path findPath(NavMesh& nav, vec3 from, vec3 to) {
    Int start = nav.nearestPoly(from), end = nav.nearestPoly(to);
  return aStar(nav.graph, start, end);  // <-- polygon adjacency
}
