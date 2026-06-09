// Grid stores threat/control values
Float influenceAt(Int x, Int y, Map& m) {
    return m.threat[x + y * m.w] - m.safety[x + y * m.w];  // <-- tactical heatmap
}
