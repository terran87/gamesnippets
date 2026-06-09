// Opaque deferred, transparent forward
void ChybridRender::Execute(Scene& s) {
    deferredOpaquePass(s);   // <-- bulk geometry via G-buffer
    forwardTransparentPass(s); // <-- alpha/sort for glass, particles
}
