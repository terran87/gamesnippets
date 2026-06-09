// Angle, projection, facing tests
f32 dot(vec3 a, vec3 b) { return a.x*b.x + a.y*b.y + a.z*b.z; }
bool facing(vec3 forward, vec3 toTarget) {
    return dot(normalize(forward), normalize(toTarget)) > 0.7f;  // <-- cosine similarity
}
