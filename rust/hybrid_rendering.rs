// Opaque deferred, transparent forward
fn hybridRender(&mut Scene s) {
    deferredOpaquePass(s);   // <-- bulk geometry via G-buffer
    forwardTransparentPass(s); // <-- alpha/sort for glass, particles
}
