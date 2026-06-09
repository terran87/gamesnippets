// Place props on terrain with rules
fn scatter(&mut Terrain t, &mut ScatterRule rule) {
    for p in poissonDisk(rule.radius, t.bounds)
        if (rule.accepts(t.height(p), t.slope(p)))
            spawn(rule.prefab, p, randomYaw());  // <-- trees/rocks placement
}
