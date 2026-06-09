// GJK distance/penetration for convex shapes
bool gjkIntersect(&mut Shape a, &mut Shape b) {
    Simplex s;
    Vec3 dir = guessDir(a, b);
    s.add(support(a,b,dir));
    while (true) {
        if (!containsOrigin(s, dir)) return false;
        if (s.size == 4) return true;  // <-- simplex encloses origin
        dir = -closestPointOnSimplex(s);
        s.add(support(a,b,dir));
    }
}
