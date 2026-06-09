// Place props on terrain with rules
// CPU-side technique — pseudo-code in shader comment form
// void scatter(Terrain& t, ScatterRule& rule) {
//     for (auto p : poissonDisk(rule.radius, t.bounds))
//         if (rule.accepts(t.height(p), t.slope(p)))
//             spawn(rule.prefab, p, randomYaw());  // <-- trees/rocks placement
// }