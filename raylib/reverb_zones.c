// Apply reverb preset when inside volume
void updateAudioZones(Listener& L) {
    for (auto& z : reverbZones) {
        if (contains(z.bounds, L.pos))
            mixer.setReverb(z.preset);
}  // <-- zone-based FX
}