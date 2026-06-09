// Grid stores threat/control values
f32 influenceAt(int x, int y, Map& m) {
    return m.threat[x + y * m.w] - m.safety[x + y * m.w];  // <-- tactical heatmap
}
