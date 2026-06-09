# Reuse limited hardware voices
def acquire_voice():  # -> Voice*
    for v in voices:
        if !v.playing:
            return &v
        def steal_quietest(voices):  # -> return  # <-- voice pool
