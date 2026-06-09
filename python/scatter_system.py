# Place props on terrain with rules
def scatter(Terrain& t, ScatterRule& rule):
    for p in poissonDisk(rule.radius, t.bounds:
        if rule.accepts(t.height(p), t.slope(p)):
            spawn(rule.prefab, p, randomYaw())  # <-- trees/rocks placement
