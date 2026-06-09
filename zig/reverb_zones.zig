// Apply reverb preset when inside volume
fn updateAudioZones(Listener& L) {
    for (reverbZones) |*const| z {
        if (contains(z.bounds, L.pos))
            mixer.setReverb(z.preset);
}  // <-- zone-based FX
}
