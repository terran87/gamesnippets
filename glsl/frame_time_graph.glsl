// Rolling ms history graph
// CPU-side technique — pseudo-code in shader comment form
// void drawFrameGraph(float dt) {
//     history[idx++ % N] = dt * 1000.f;
//     for (int i = 0; i < N; ++i) drawBar(i, history[i], budgetMs);  // <-- perf HUD
// }