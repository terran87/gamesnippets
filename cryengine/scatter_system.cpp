// Place props on terrain with rules
void Cscatter::Execute(Terrain& t, ScatterRule& rule) {
    for (auto p : poissonDisk(rule.radius, t.bounds))
        if (rule.accepts(t.height(p), t.slope(p)))
            spawn(rule.prefab, p, randomYaw());  // <-- trees/rocks placement
}
