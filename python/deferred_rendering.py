# G-buffer pass then lighting pass
def deferred_render(Scene& s):
    bindGBuffer()  # albedo, normal, depth
    for o in s.objects:  # <-- geometry to G-buffer
        bindLightingTarget()
        for L in s.lights:
            drawFullscreenQuad(L)  # <-- light accumulation from G-buffer
