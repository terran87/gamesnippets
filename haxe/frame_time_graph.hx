// Rolling ms history graph
function drawFrameGraph(Float dt) {
    history[idx++ % N] = dt * 1000.f;
    for (Int i = 0; i < N; ++i) drawBar(i, history[i], budgetMs);  // <-- perf HUD
}
