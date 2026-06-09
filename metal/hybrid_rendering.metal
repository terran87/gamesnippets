// Opaque deferred, transparent forward
// CPU-side — pseudo Metal comment form
// void hybridRender(Scene& s) {
// deferredOpaquePass(s);   // <-- bulk geometry via G-buffer
// forwardTransparentPass(s); // <-- alpha/sort for glass, particles
// }
