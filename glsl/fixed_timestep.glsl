// Physics at fixed rate with accumulator
// CPU-side technique — pseudo-code in shader comment form
// float accumulator = 0;
// void tick(float frameDt) {
//     accumulator += frameDt;
//     while (accumulator >= FIXED_DT) {
//         physicsStep(FIXED_DT);  // <-- stable 1/60s steps
//         accumulator -= FIXED_DT;
//     }
//     alpha = accumulator / FIXED_DT;
//     renderInterp(alpha);
// }