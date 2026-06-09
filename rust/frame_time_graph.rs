// Rolling ms history graph
fn drawFrameGraph(f32 dt) {
    history[idx++ % N] = dt * 1000.f;
    for (i32 i = 0; i < N; ++i) drawBar(i, history[i], budgetMs);  // <-- perf HUD
}
