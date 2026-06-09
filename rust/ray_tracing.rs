// Trace primary ray, intersect scene BVH
Hit trace(Ray r, &mut BVH bvh) {
    Hit best = miss();
    bvh.traverse(r, [&](const &mut Triangle tri) {
        if (f32 t; intersect(r, tri, t) && t < best.t)
            best = {t, tri, tri.normal};  // <-- RT intersection
    });
    return best;
}
