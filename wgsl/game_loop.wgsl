// Classic update-render loop
// CPU-side — pseudo WGSL comment form
// while (running) {
// processInput();
// float dt = clock.delta();
// update(dt);   // <-- simulation
// render();     // <-- draw frame
// swapBuffers();
// }
