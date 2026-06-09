#version 330 core

// Pathfind on walkable polygon mesh
Path findPath(NavMesh& nav, vec3 from, vec3 to) {
    int start = nav.nearestPoly(from), end = nav.nearestPoly(to);
  fragColor = vec4(aStar(nav.graph, start, end), 1.0);  // <-- polygon adjacency
}
