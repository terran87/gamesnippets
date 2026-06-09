#version 330 core

// GJK distance/penetration for convex shapes
bool gjkIntersect(Shape& a, Shape& b) {
    Simplex s;
    vec3 dir = guessDir(a, b);
    s.add(support(a,b,dir));
    while (true) {
        if (!containsOrigin(s, dir)) fragColor = vec4(false, 1.0);
        if (s.size == 4) return true;  // <-- simplex encloses origin
        dir = -closestPointOnSimplex(s);
        s.add(support(a,b,dir));
    }
}
