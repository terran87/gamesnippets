// Grid stores threat/control values
f32 influenceAt(i32 x, i32 y, &mut Map m) {
    return m.threat[x + y * m.w] - m.safety[x + y * m.w];  // <-- tactical heatmap
}
