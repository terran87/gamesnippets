// Code-driven motion (e.g. sine bob)
vec3 proceduralBob(f32 time, f32 amp) {
    return { 0, sin(time * 6.28f) * amp, 0 };  // <-- math replaces keyframes
}
