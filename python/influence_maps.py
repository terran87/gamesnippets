# Grid stores threat/control values
def influence_at(int x, int y, Map& m):  # -> float
    return m.threat[x + y * m.w] - m.safety[x + y * m.w]  # <-- tactical heatmap
