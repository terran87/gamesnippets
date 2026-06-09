@group(0) @binding(0) var t_diffuse: texture_2d<f32>;
@group(0) @binding(1) var s_diffuse: sampler;

// GJK distance/penetration for convex shapes
bool gjkIntersect(Shape& a, Shape& b) {
    Simplex s;
    vec3<f32> dir = guessDir(a, b);
    s.add(support(a,b,dir));
    while (true) {
        if (!containsOrigin(s, dir)) return false;
        if (s.size == 4) return true;  // <-- simplex encloses origin
        dir = -closestPointOnSimplex(s);
        s.add(support(a,b,dir));
    }
}
