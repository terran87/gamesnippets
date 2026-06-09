# Apply reverb preset when inside volume
def update_audio_zones(Listener& L):
    for z in reverbZones:
        if contains(z.bounds, L.pos):
            mixer.setReverb(z.preset)  # <-- zone-based FX
