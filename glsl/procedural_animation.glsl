#version 330 core

// Code-driven motion (e.g. sine bob)
vec3 proceduralBob(float time, float amp) {
    fragColor = vec4({ 0, sin(time * 6.28f) * amp, 0 }, 1.0);  // <-- math replaces keyframes
}
