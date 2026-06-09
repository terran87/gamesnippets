// Angle, projection, facing tests
float dot(Vector3 a, Vector3 b) { return a.x*b.x + a.y*b.y + a.z*b.z; }
bool facing(Vector3 forward, Vector3 toTarget) {
    return dot(normalize(forward), normalize(toTarget)) > 0.7f;  // <-- cosine similarity
}
