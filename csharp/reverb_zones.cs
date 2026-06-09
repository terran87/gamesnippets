// Apply reverb preset when inside volume
void updateAudioZones(ref Listener L) {
    foreach (var z in reverbZones) {
        if (contains(z.bounds, L.pos))
            mixer.setReverb(z.preset);
}  // <-- zone-based FX
}
