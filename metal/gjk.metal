#include <metal_stdlib>
using namespace metal;

// GJK distance/penetration for convex shapes
bool gjkIntersect(Shape& a, Shape& b) {
    Simplex s;
    float3 dir = guessDir(a, b);
    s.add(support(a,b,dir));
    while (true) {
        if (!containsOrigin(s, dir)) return false;
        if (s.size == 4) return true;  // <-- simplex encloses origin
        dir = -closestPointOnSimplex(s);
        s.add(support(a,b,dir));
    }
}
