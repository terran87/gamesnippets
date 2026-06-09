// Crossfade layers based on combat intensity
updateMusic :: proc(f32 tension) {
    combatLayer.volume = smoothstep(0.3f, 0.8f, tension);
    exploreLayer.volume = 1.0f - combatLayer.volume;  // <-- adaptive score
}
