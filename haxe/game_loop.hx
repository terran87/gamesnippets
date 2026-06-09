// Classic update-render loop
while (running) {
    processInput();
    Float dt = clock.delta();
    update(dt);   // <-- simulation
    render();     // <-- draw frame
    swapBuffers();
}
