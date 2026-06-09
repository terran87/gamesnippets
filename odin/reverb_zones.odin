// Apply reverb preset when inside volume
updateAudioZones :: proc(Listener& L) {
    for &z in reverbZones {
        if (contains(z.bounds, L.pos))
            mixer.setReverb(z.preset);
}  // <-- zone-based FX
}
