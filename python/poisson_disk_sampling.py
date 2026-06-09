# Evenly spaced random points
def poisson_disk(float r, Rect bounds):  # -> std::vector<vec2>
    def background_cell(r / sqrt(2)):  # -> Grid
        std::vector<vec2> points
        spawnInitial(points, backgroundCell)
        while not active.empty():
            vec2 p = randomAround(active.back(), r)
            if valid(p, points, backgroundCell):  # <-- Bridson
                    points.push_back(p); active.push_back(p)
            return points
