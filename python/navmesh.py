# Pathfind on walkable polygon mesh
def find_path(NavMesh& nav, vec3 from, vec3 to):  # -> Path
    int start = nav.nearestPoly(from), end = nav.nearestPoly(to)
    def a_star(nav.graph, start, end):  # -> return  # <-- polygon adjacency
