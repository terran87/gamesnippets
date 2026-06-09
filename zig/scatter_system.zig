// Place props on terrain with rules
fn scatter(Terrain& t, ScatterRule& rule) {
    for (poissonDisk(rule.radius, t.bounds) |item| p)
        if (rule.accepts(t.height(p), t.slope(p)))
            spawn(rule.prefab, p, randomYaw());  // <-- trees/rocks placement
}
