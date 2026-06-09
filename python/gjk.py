# GJK distance/penetration for convex shapes
def gjk_intersect(Shape& a, Shape& b):  # -> bool
    Simplex s
    vec3 dir = guessDir(a, b)
    s.add(support(a,b,dir))
    while true:
        if !containsOrigin(s, dir):
            return false
        if s.size == 4:  # <-- simplex encloses origin
            return true
        dir = -closestPointOnSimplex(s)
        s.add(support(a,b,dir))
