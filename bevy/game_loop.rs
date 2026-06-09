// Classic update-render loop
while (running) {
    processInput();
    f32 dt = clock.delta();
    update(dt);   // <-- simulation
    render();     // <-- draw frame
    swapBuffers();
}
