# Crossfade layers based on combat intensity
def update_music(float tension):
    combatLayer.volume = smoothstep(0.3f, 0.8f, tension)
    exploreLayer.volume = 1.0f - combatLayer.volume  # <-- adaptive score
