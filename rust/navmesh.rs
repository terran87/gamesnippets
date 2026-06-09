// Pathfind on walkable polygon mesh
Path findPath(&mut NavMesh nav, Vec3 from, Vec3 to) {
    i32 start = nav.nearestPoly(from), end = nav.nearestPoly(to);
  return aStar(nav.graph, start, end);  // <-- polygon adjacency
}
