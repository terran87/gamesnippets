# Opaque deferred, transparent forward
def hybrid_render(Scene& s):
    deferredOpaquePass(s)  # <-- bulk geometry via G-buffer
    forwardTransparentPass(s)  # <-- alpha/sort for glass, particles
