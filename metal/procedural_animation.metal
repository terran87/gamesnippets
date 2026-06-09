#include <metal_stdlib>
using namespace metal;

// Code-driven motion (e.g. sine bob)
float3 proceduralBob(float time, float amp) {
    return { 0, sin(time * 6.28f) * amp, 0 };  // <-- math replaces keyframes
}
