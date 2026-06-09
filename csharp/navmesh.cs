// Pathfind on walkable polygon mesh
Path findPath(ref NavMesh nav, Vector3 from, Vector3 to) {
    int start = nav.nearestPoly(from), end = nav.nearestPoly(to);
  return aStar(nav.graph, start, end);  // <-- polygon adjacency
}
