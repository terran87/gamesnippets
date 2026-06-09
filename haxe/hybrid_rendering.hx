// Opaque deferred, transparent forward
function hybridRender(Scene& s) {
    deferredOpaquePass(s);   // <-- bulk geometry via G-buffer
    forwardTransparentPass(s); // <-- alpha/sort for glass, particles
}
