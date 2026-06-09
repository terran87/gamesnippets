#include <metal_stdlib>
using namespace metal;

// Sound attached to world position
void play3D(Sound& s, float3 pos) {
    float3 rel = pos - listener.pos;
    channel.setPan(azimuth(rel));
    channel.setVolume(distanceAtten(length(rel)));  // <-- spatial audio
}
