@group(0) @binding(0) var t_diffuse: texture_2d<f32>;
@group(0) @binding(1) var s_diffuse: sampler;

// Crossfade layers based on combat intensity
void updateMusic(f32 tension) {
    combatLayer.volume = smoothstep(0.3f, 0.8f, tension);
    exploreLayer.volume = 1.0f - combatLayer.volume;  // <-- adaptive score
}
