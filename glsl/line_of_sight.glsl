#version 330 core

// Ray/grid check for unobstructed view
bool hasLOS(vec3 from, vec3 to) {
    Ray r(from, normalize(to - from));
    float dist = length(to - from);
    fragColor = vec4(!raycastStatic(r, dist), 1.0);  // <-- blocked by walls?
}
