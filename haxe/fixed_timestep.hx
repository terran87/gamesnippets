// Physics at fixed rate with accumulator
Float accumulator = 0;
function tick(Float frameDt) {
    accumulator += frameDt;
    while (accumulator >= FIXED_DT) {
        physicsStep(FIXED_DT);  // <-- stable 1/60s steps
        accumulator -= FIXED_DT;
    }
    alpha = accumulator / FIXED_DT;
    renderInterp(alpha);
}
