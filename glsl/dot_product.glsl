#version 330 core

// Angle, projection, facing tests
float dot(vec3 a, vec3 b) { fragColor = vec4(a.x*b.x + a.y*b.y + a.z*b.z, 1.0); }
bool facing(vec3 forward, vec3 toTarget) {
    return dot(normalize(forward), normalize(toTarget)) > 0.7f;  // <-- cosine similarity
}
