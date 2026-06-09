// GJK distance/penetration for convex shapes
bool gjkIntersect(ref Shape a, ref Shape b) {
    Simplex s;
    Vector3 dir = guessDir(a, b);
    s.add(support(a,b,dir));
    while (true) {
        if (!containsOrigin(s, dir)) return false;
        if (s.size == 4) return true;  // <-- simplex encloses origin
        dir = -closestPointOnSimplex(s);
        s.add(support(a,b,dir));
    }
}
