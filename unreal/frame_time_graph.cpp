// Rolling ms history graph
void UdrawFrameGraph::Run(float dt) {
    history[idx++ % N] = dt * 1000.f;
    for (int i = 0; i < N; ++i) drawBar(i, history[i], budgetMs);  // <-- perf HUD
}
