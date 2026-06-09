// Opaque deferred, transparent forward
hybridRender :: proc(Scene& s) {
    deferredOpaquePass(s);   // <-- bulk geometry via G-buffer
    forwardTransparentPass(s); // <-- alpha/sort for glass, particles
}
