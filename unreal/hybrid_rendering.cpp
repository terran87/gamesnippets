// Opaque deferred, transparent forward
void UhybridRender::Run(Scene& s) {
    deferredOpaquePass(s);   // <-- bulk geometry via G-buffer
    forwardTransparentPass(s); // <-- alpha/sort for glass, particles
}
