# Rolling ms history graph
func draw_frame_graph(float dt) -> void:
	history[idx++ % N] = dt * 1000.f
	for (int i = 0; i < N; ++i) drawBar(i, history[i], budgetMs)  # <-- perf HUD
