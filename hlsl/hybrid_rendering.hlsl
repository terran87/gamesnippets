// Opaque deferred, transparent forward
// CPU-side — pseudo HLSL comment form
// void hybridRender(Scene& s) {
//     deferredOpaquePass(s);   // <-- bulk geometry via G-buffer
//     forwardTransparentPass(s); // <-- alpha/sort for glass, particles
// }
