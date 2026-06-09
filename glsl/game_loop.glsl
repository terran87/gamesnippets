// Classic update-render loop
// CPU-side technique — pseudo-code in shader comment form
// while (running) {
//     processInput();
//     float dt = clock.delta();
//     update(dt);   // <-- simulation
//     render();     // <-- draw frame
//     swapBuffers();
// }