// Physics at fixed rate with accumulator
f32 accumulator = 0;
tick :: proc(f32 frameDt) {
    accumulator += frameDt;
    while (accumulator >= FIXED_DT) {
        physicsStep(FIXED_DT);  // <-- stable 1/60s steps
        accumulator -= FIXED_DT;
    }
    alpha = accumulator / FIXED_DT;
    renderInterp(alpha);
}
