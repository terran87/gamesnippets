-- Apply reverb preset when inside volume
function updateAudioZones(Listener& L) 
    for _, z in ipairs(reverbZones) 
        if (contains(z.bounds, L.pos))
            mixer.setReverb(z.preset);
  -- <-- zone-based FX
