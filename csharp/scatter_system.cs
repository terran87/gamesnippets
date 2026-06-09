// Place props on terrain with rules
void scatter(ref Terrain t, ref ScatterRule rule) {
    foreach (var p in poissonDisk(rule.radius, t.bounds))
        if (rule.accepts(t.height(p), t.slope(p)))
            spawn(rule.prefab, p, randomYaw());  // <-- trees/rocks placement
}
