@group(0) @binding(0) var t_diffuse: texture_2d<f32>;
@group(0) @binding(1) var s_diffuse: sampler;

// Sound attached to world position
void play3D(Sound& s, vec3<f32> pos) {
    vec3<f32> rel = pos - listener.pos;
    channel.setPan(azimuth(rel));
    channel.setVolume(distanceAtten(length(rel)));  // <-- spatial audio
}
