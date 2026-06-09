// Classic update-render loop
while (running) {
    processInput();
    float dt = clock.delta();
    update(dt);   // <-- simulation
    render();     // <-- draw frame
    swapBuffers();
}
