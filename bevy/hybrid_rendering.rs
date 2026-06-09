// Opaque deferred, transparent forward
fn hybridRender(Scene& s) {
    deferredOpaquePass(s);   // <-- bulk geometry via G-buffer
    forwardTransparentPass(s); // <-- alpha/sort for glass, particles
}
