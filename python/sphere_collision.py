# Sphere-sphere distance test
def spheres(Vec3 a, float ra, Vec3 b, float rb):  # -> bool
    float d2 = distSq(a, b)
    float r = ra + rb
    return d2 <= r * r  # <-- simple radius sum
